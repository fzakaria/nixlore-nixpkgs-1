From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sun, 20 Jul 2025 05:18:44 +0000
Message-ID: <412029.c3093213081@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3093213081
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, what do we think of making the type exposed by this PR `mergeUniqueOption`? I think that would make it *clear* that it is not really an end-state answer to RFC 0042, but just a building block.

Most of my - admittely somewhat verbose - discussion above can be summarized as "Yes, but please, *this thing* doesn't need to fundamentally change, it's already usable and *needs to exist*", however i ended up bringing up one important usability point in all that thinking:

I believe the default merging method of concatenating separate definitons is just straight up a footgun and we should avoid it. In the current PR, this would look like changing both instances of `listOf node` into `types.uniq (listOf node)`.

those two instances (in `children =` as well as `valueType =`) can/should probably just be merged into a single `document` type, and that should have its options hidden: there's no need to expose the toplevel `type`,`arguments`,`properties` submodule options; these are really already defined as part of our KDL format. and, they should "technically" just be implementation details of the representation between `kdl.lib.node` and `kdl.lib.generate`. of course, we're going to keep their shape stable, but we don't need to expose that shape in *every appication's options in the manual*. it should just link to the one source for documentation on.

### making the kdl type more precise

i also think it's probably a mistake exposing the full module system in the values of those types? ideally, we want an array of `kdl.lib.node` to be a *fully formed* KDL document, that `kdl.type` will *validate*, right? does this make sense? i don't think that "typecheck" should be allowing e.g `lib.mkMerge` on its children, because really that just means "concatenate" (whereas merging is application-specific); so the user should be using primitives like `++` and `concatLists` here. therefore, i think it makes sense to e.g. apply the `uniq` bound on basically everything in a node. this restricts what the end user can do with this.

i'd love for the kdl type to basically only accept the same things as `jsonkdl`. *except* that it also validates the input at nix-eval-time and can provide better type errors in Nix evaluation. it should also normalize a "partial" KDL document (something like `[{name = "node";}]`) into a fully formed one with every option defaulted (like `[{name = "node"; type = null; arguments = []; properties = {}; children = [];}]`). this normalization is already done, but it should be *the only observable effect* of merging the KDL document.

using `uniq` on everything gets most of the way there, but still allows the elements of the list to be `lib.mkIf` to "eliminate" a node. again, i think that this probably a mistake. i think that the KDL document *typecheck* should not allow conditionals like this (just use regular language primitives; this is all being eval'd and `toJSON`ed in one go anyway). we could make a simpler list type, that suits the KDL needs, and only accepts a flat list of KDL nodes.

in fact, i did exactly that, [here's what i mean by all this](https://github.com/sodiboo/nixpkgs/commit/5acafe960b81256bde7bf80ff6aae77a1039a5a0). (note: you can still mess around with `lib.mkIf` in the types, names, and values-with-explicit-type-annotation; but this can only ever be passed to `mergeEqualOption` so you can't get any "weird" results; note 2: i made sure you can't do arbitrary module evaluation, by making every submodule check `isAttrs` and `shorthandOnlyDefinesConfig=true`, which is implicit for `types.submodule`)

---

ultimately, the most important thing to me, is just that the *very toplevel* type must be `mergeUniqueOption`. the rest of it *ought to* be "locked down" too so it's more difficult to use incorrectly; we shouldn't allow weird module stuff in it.

### making the kdl type more ergonomic

the above solution has one major drawback: the absolute toplevel list is now strict in its "final" length; which *is* problematic. because, if you want to, for instance, add an optional node, then the condition for adding that node must now be evaluated to get the fact that the document as a whole is a list. so it *is* actually not as lazy as one would prefer. in particular, the forced basic typecheck on every option (even without calling `merge` or using the option) could potentially evaluate more than we'd like. this expression demonstrates what i mean by this: `builtins.typeOf ([] ++ (if builtins.trace "hello" true then ["example"] else []))`

consider this: it totally makes sense to insert a partial KDL document into a KDL document! that's quite useful, actually. in many parts of my niri settings rendering code, i render out a "partial document": e.g. the entire `input` section is just a node, but the `spawn-at-startup` "section" is actually arbitrarily many nodes; both of these are partial documents, and the latter *has* to be a list in and of itself. in my code, [i wrap the entire document in a "normalization" function that flattens the entire document](https://github.com/sodiboo/niri-flake/blob/1663b8f450988a64d9777f377efbd2fd8f3f243b/settings.nix#L3231) for precisely this purpose (since Nix has no "splat" syntax). [i even reimplement a `mkIf`-equivalent](https://github.com/sodiboo/niri-flake/blob/1663b8f450988a64d9777f377efbd2fd8f3f243b/settings.nix#L3240).

i *think* these kinds of operations will be quite common, so what if we just support them first-class? well, basically the changes needed to do so are quite minimal: the "KDL document" type is now more like `(types.listOf(...)).merge`; it will expand `lib.mkIf`, but because it knows *exactly* what its "element" type is, it can recursively descend down all "lists" (partial documents) until it gets a flattened list of nodes. This is a lot nicer to write complex rendering code for ("rendering" == "turning Nix options into a KDL document"). [Here's where i did that](https://github.com/sodiboo/nixpkgs/commit/40e6bb3166b752b66d703c85383593b8d3680465). this solves the strictness issues with making the toplevel type `mergeUniqueOption`.
