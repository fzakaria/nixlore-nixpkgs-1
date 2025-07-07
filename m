From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Mon, 07 Jul 2025 00:04:10 +0000
Message-ID: <421313.rc2188748357@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2188748357
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
> @@ -3,39 +3,37 @@
> [...]
> +        insecureArgStr = lib.optionalString (!(lib.hasPrefix "https" url)) "--insecure";
>  
> -    inherit url rev;
> -    inherit preferLocalBuild;
> -  }
> +        outputHashAlgo = if hash != null then null else "sha256";
> +        outputHashMode = "recursive";
> +        outputHash = args.hash or args.sha256 or lib.fakeSha256;

Nit: `lib.fakeSha256` should be replaced with `lib.fakeHash`, and the `outputHashAlgo` should also be specified when `hash = ""`.

We need to decide if we would like to override `hash` or `outputHash`, and reference the corresponding hash variable when deciding on `outputHashAlgo`.
