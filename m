From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Thu, 28 Mar 2024 02:44:33 +0000
Message-ID: <293498.rc1542244859@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531438958@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531438958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1542244859
X-GitHub-Login: ShamrockLee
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

> So my idea was to simple put all unpacked files into a directory named `args.pname` to satisfy the directory-"requirement"—in which a directory must be present afterwards—of the `unpackPhase`.
>  So introducing subSourceRoot might not provide the solution that is needed…

That makes sense. `subSourceRoot` doesn't seem to scratch the itch.

Then, how about setting `sourceRoot = "${args.pname}"` by default, and tell people to always set `sourceRoot` to `"${pname}"` or its sub-directory inside Nixpkgs manual or comment block?

The current implementation will result in developer setting `sourceRoot = "subdir"` and see `sourceRoot is hello-bin/subdir` in the build log. Setting `sourceRoot = "${pname}/subdir"` avoids such inconsistency.

From the search result inside the Nixpkgs code base with regular expression `sourceRoot =.*sourceRoot`, no build helpers provided in Nixpkgs change `sourceRoot` transparently like this. The only exception is [`buildIntegration`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/dd-agent/integrations-core.nix#L54) defined locally inside a `let ... in` block.

I could only express my point of view instead of requesting a change, as I'm nither a committer nor a Darwin user. The design choice will be made by you and the committers.
