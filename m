From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Fri, 18 Jul 2025 17:05:42 +0000
Message-ID: <412029.c3090113652@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3090113652
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you suggest that every module should implement their own mapping?

For now, with just the kdl format, yes, every module making *direct use of it* would provide their own mapping. I'm not super well-informed of all the potential packages that want to make use of this, but for e.g. niri i already maintain a comprehensive `settings`-like mapping. Its ideal output is a representation of a KDL document, exactly the *input* to this PR. Internally, i manipulate the *structured representation of the KDL document*, so it's also necessary to have such a higher level representation of a KDL document. I also maintain a serializer in that repo, which can be eliminated entirely if there is a proper format definition in nixpkgs.

> But this would mean that for now, it'd be easier to just provide a `types.lines` option and write it verbatim?

The KDL format behaves *similarly* to `types.lines`, yes, but i don't think it's "better" to use that one: if you do this, you will be exposed to nuances of the KDL syntax. `formats.kdl` abstracts the syntax and formatting (including differences between v1/v2). It also makes correctly inserting *strings* way more painful: if you wanted to insert stuff inside of e.g. [niri's `custom-shader` option](https://github.com/YaLTeR/niri/wiki/Configuration:-Animations#custom-shader) as a string literal, you'd have to think about *three* nested string syntaxes (GLSL-in-KDL-in-Nix), as opposed to just two if we support serializing KDL documents in nixpkgs.

> Fair. I apologize for bike shedding again, I thought that this would be necessary in order to get things moving, but it'd make more sense to have it in a separate PR.

I do think it's useful discussion; i don't want to discourage it altogether, it's just *definitely not* what this PR needs.

> The thing that bothers me however is that this seems to not be an issue for the other config formats; their `generate` functions are able to be used for RFC 0042 compliance just fine. Is this just a byproduct of being easier formats to map one-to-one or is that actually the point of `pkgs.formats`? This is unclear to me and I don't think I was able to find information on this.

This is a byproduct of those formats being easier to map to Nix. I've heard a hypothesis that "every serialization format is either JSON or XML".

Nix is very easy to map to JSON-like formats, which is almost every single one of them, because that's the native representation of data structures in every programming language (except like, uiua). YAML is just a remix of JSON, so is TOML. INI is just JSON with slight restrictions; systemd units are like INI (which is like JSON). And Nix's data model is also basically the same as JSON (except we can also represent infinitely nested objects; serialization of these will *fail*). The thing that these formats have in common is that their primary mode of composition is a *set of attributes* with unique named keys. That's why they're so easy to merge, as well, because this is the same composition primitive that `evalModules` requires.

XML is fundamentally based on the "node", which may have certain structured attributes, but then have a *list* of children. There's no uniqueness requirement. Concatenation *is* the way to merge them. If you have multiple parts of a config, you concatenate them to get the full config. The problem is that `evalModules` allows different places of evaluation to define the *same* part of the config. Merging is only an issue when you have two entirely different spots in the niri config defining e.g. `input {}` configuration. With JSON-like composition, the module system *has* to pick which value to choose, or if it's an attrset defined in two places with the same priority, there is *only one way to merge them*: key-by-key. with XML-like composition, the module system *doesn't know* that there is a conflicting value: There is nothing inherent to the config format that defines this. It's also *application-specific* whether the correct course of action is to "merge" with a previous node (`input {}` section), or always concatenate (`spawn-at-startup` entry).

KDL is like XML. Also, nginx configuration, and Caddyfiles, are both like XML They also have a much more nuanced syntax than KDL, which is why KDL is a very great fit for being serialized in nixpkgs and they're not.

I *assume* that the point of `pkgs.formats` *was* originally to define serialization primitives for Nix representations of data formats, which could be used to represent a mergeable configuration in its entirety, without needing to map stuff to Nix. It's also in `pkgs` because the generation functions can depend on the rest of nixpkgs (e.g. our generation depends on the `jsonkdl` package (to encode KDL-in-JSON and then convert that to actual-KDL). However, i don't *think* that's what it *ought to represent*: it should just be serialization of those formats. The fact that JSON-like formats also represent a fully mergeable *configuration* as-is, makes everyone's lives a lot easier. But that is *really just a coincidence* of those formats being *genuinely easier to deal with*. It shouldn't be the requirement that every format in `pkgs.formats` is equally easy to merge with overrides.

Also, our issues are *not* unique to "XML-like" formats, even. For instance, in systemd configuration, there currently is *no way* in NixOS to remove a single `After=` bound from a service. The only way to "remove" a bound that is already set, is to *overwrite all the bounds*. This is arguably "wrong", because you should be able to create negative overrides: that's the *entire point of the module system*.

The problem is with merging lists: If lists had more nuanced merging option than `lib.mkOverride` and `lib.mkOrder`, then KDL would automatically benefit from all those same options.

A better name than "JSON-like" and "XML-like" formats is "set-oriented" and "list-oriented". Neither are inherently impossible to deal with, and *both* actually support both kinds of syntax (i said systemd was JSON-like, but `After=` is a list!) and it's *just the lists* that are painful to deal with. The reason KDL has huge usability issues this way, is because *the entire config is a list at the top level*, so it's *entirely concatenative*.

---

With all this out of the way, maybe a method we could use to *force* module authors to write more "sound" KDL modules, is to actually make the main KDL type `mergeUnqiueOption`? this prevents users from shooting themselves in the foot by accidentally declaring the same section twice in different files, and then generating a completely wrong-shaped configuration. Some kind of `extensible-kdl` settings format would eventually lift this restriction.

Making it `mergeUniqueOption`-only, would also at least fit my `niri-flake` use case, because as explained, my module ideally outputs natively a fully-formed KDL document that shouldn't be modified any further.

At the level of niri, i think a sufficient configuration to expose is just a single `config` which is a `mergeUniqueOption` KDL document. There aren't any other nixpkgs or home-manager modules which would want to modify it, except, like, `stylix`. :( (but this theming is fairly trivial and such projects could have a template for inserting their values into your config). That is totally usable in the real world, by actual users. [The author of this PR does exactly that, in present day](https://codeberg.org/kiara/dots/src/commit/5f546c2838e4617de117df8a8d0039b369196053/system/niri/config.nix). [Eons ago, this is what my configuration used to do](https://github.com/sodiboo/system/commit/bb3962e7cfdb371b4039ae30c2cde30ea09a3d8c). [Here's another config like that](https://github.com/dscv101/andromeda/blob/main/andromeda-niri/config.nix). [This one, too](https://github.com/veryfastman/nix-config/blob/480ddf2f0ebd0c047371049a33e19a061c2df3a2/machines/laptop/niri_conf.nix).

Proper merging of multiple definitions of the same part of the same config, *can* wait, because it's only actually a huge concern on "core" dependencies, which are used in *several other places throughout nixpkgs*. I'm not aware of any other KDL-configured application like that.
