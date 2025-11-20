From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Thu, 20 Nov 2025 01:32:27 +0000
Message-ID: <422272.c3555351472@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3555351472
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just returning to this now.

@infinisil What infinite recursion are you trying to solve here? This PR doesn't introduce infinite recursion in `getSubOptions`, it restricts the recursion such that that won't happen (with this PR, the only option types that will cause `getSubOptions` to recurse infinitely will also cause the `check` function to recurse infinitely if given a value that should fail, e.g. `let foo = either str foo` will recurse infinitely if you try to set this to a number, so it's already a broken type). Putting limits on infinite recursion is only useful if we're going to go for unrestricted recursion, which is certainly worth exploring but I'm not convinced it won't have a performance problem (a depth limit doesn't account for recursive types that recurse multiple times, e.g. having both `listOf rootType` and `attrsOf rootType`, those make the recursion exponential instead of linear).

This PR does have the potential issue of a recursive submodule that doesn't declare `visible = "shallow"` and got away with it because it was being omitted from docs before, but a recursion limit in `getSubOptions` doesn't do anything to change that. @hsjobeki you said "The only "problem" is that `getSubOptions` can't traverse it.", except it can, it's `optionAttrSetToDocList` that fails here not `getSubOptions`. And the solution to this is to write `visible = "shallow"` on the submodule. A recursion limit just lets us proceed with documentation generation in the face of such a submodule, but it doesn't actually fix that type, and we'll end up generating documentation for N levels of recursive options, which isn't good.

What's more, recursive submodules are pretty rare (or at least, recursive submodules that use `either` in the recursion), but just having bugs in the definition of options that are omitted from doc generation is unfortunately not that rare, as evidenced by the fact that this PR fixes 5 modules[^1] that have such bugs, but didn't have to fix any recursive submodules. We already have to accept that undocumented options may have bugs and there's no way to work around that, such bugs will cause doc generation to fail once those options start being included, and so I really don't see the big deal in saying that recursive submodules (that use `either` in the recursion) that forgot to specify `visible = "shallow"` will also end up needing to be fixed (assuming there even are any that will get hit by this).

[^1]: One module has actually fixed one of its bugs already, I need to rebase this PR, but it just replaced a deprecated function. I think that module will still fail because it doesn't have a `defaultText` and the `default` references a config value from another module, which is actually a perfect example of a perfectly-written option that still fails documentation generation and nothing we do will avoid that failure.
