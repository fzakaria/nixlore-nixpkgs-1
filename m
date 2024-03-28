From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Thu, 28 Mar 2024 01:14:15 +0000
Message-ID: <293498.rc1542198846@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531436723@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531436723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1542198846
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

For some reason I thought both existed, @ShamrockLee. Grep'ing through the packages around 80 use `dontCheck` (likely including some false positives). Is this something that could and should be cleaned up too at some point?
