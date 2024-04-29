From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Mon, 29 Apr 2024 21:33:48 +0000
Message-ID: <293498.rc1583806174@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531436723@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531436723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1583806174
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenvNoCC.mkDerivation (args // {
> +  dontMakeSourcesWritable = args.dontMakeSourcesWritable or true;
> +  dontPatch = args.dontPatch or true;
> +  dontConfigure = args.dontConfigure or true;
> +  dontBuild = args.dontBuild or true;
> +  dontStrip = args.dontStrip or true;
> +  dontFixup = args.dontFixup or true;
> +  dontCheck = args.dontCheck or true;

ℹ️ Here are the three PRs ~#307823~(merged), ~#307835~(merged), #307838 ~(draft)~ that remove `dontCheck` from the packages mentioned earlier. Some PRs also update and/or modernize some of the packages.
