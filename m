From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Thu, 28 Mar 2024 01:14:22 +0000
Message-ID: <293498.rc1542198912@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531438958@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531438958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1542198912
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontConfigure = args.dontConfigure or true;
> +  dontBuild = args.dontBuild or true;
> +  dontStrip = args.dontStrip or true;
> +  dontFixup = args.dontFixup or true;
> +  dontCheck = args.dontCheck or true;
> +  doInstallCheck = args.doInstallCheck or false;
> +
> +  sourceRoot = "${args.pname}/${sourceRoot}";

I think this might be a bit more involved than it seems and possibly a more elegant way exists to solve what the current approach solves.

Most of the binary sources unpack multiple files, a directory, or a one or more archive files (often named `Payload`). Yet some packages unpack a single binary, which made¹ the `unpackPhase` fail for me. Given the variety of binary source packages (dmg with file(s), pkg with file(s), dmg with archive(s), pkgs with archive(s)) it seems easier to unpack each "layer" and take it from there instead of trying to analyse what the "best" unpack strategy for a particular package is. Not that some packages also need multiple levels of unpacking, e.g. [`karabiner-elements`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/karabiner-elements/default.nix#L16-L24).

So my idea was to simple put all unpacked files into a directory named `args.pname` to satisfy the directory-"requirement"—in which a directory must be present afterwards—of the `unpackPhase`.
So introducing `subSourceRoot` might not provide the solution that is needed…

Have I been able to explain my thinking around this well?
What are alternative approaches for this challenge?

────────────
¹ Maybe this has been addressed as I cannot not reproduce the issue; possibly my quick tests for this comment have been too simple to not trigger the error. I'll keep my 👀  peeled.
