From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 17:53:01 +0000
Message-ID: <400351.c2888513295@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888513295
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought a bit more about the entrypoint for this in #402298.
> 
> And no, my proposal would not be limited to _only_ those `useXX` style things. My idea would be to provide them on-top to some "collections" of options. The `useXX` style arguments would only be useful for stuff like `pkgsBolt`, IIRC. Those where you want a better CLI interface for some experiments. For LLVM, you'd still put together all the options you need for a sensible configuration and have a shortcut like `llvm.pkgs.hello`. Or `static.pkgs.hello` etc.

Then we'll be in the same situation as before where we would essentially have `pkgsLLVM`, `pkgsBolt`, etc. What difference does it give aside from having a different name and being easier to access via the CLI?

> Well, that's kind of exactly my point. There is a certain degree of compatibility that we should keep.. and I fear this will be higher when introducing variants. Personally, I wouldn't mind, **if** we come up with a better interface that solves all those problems, to actually deprecate and eventually remove the `pkgsXXX` "variants" entirely.

Yeah, though we'd likely still need something like what this PR does. Imo, `pkgs*` is an easier way to indicate toolchains or most variants. Though I can see setting some up for individual options.

> > and would likely still have the problem of eval with aliases if we shoved it into aliases.
> 
> I don't understand this part.

My point here was that some people, like myself, want to evaluate and build variants. However, if it's in aliases then we'd get a bunch of eval errors due to throw. Separating it with a config option makes it possible to separate what can be built from what shouldn't be touched in a CI.
