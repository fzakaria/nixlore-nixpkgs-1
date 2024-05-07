From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: Add darwin support
Date: Tue, 07 May 2024 22:18:30 +0000
Message-ID: <308204.rc1593165346@nixpkgs.nixlore.dev>
In-Reply-To: <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
References: <308204@nixpkgs.nixlore.dev> <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308204#discussion_r1593165346
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/generic.nix b/pkgs/applications/misc/parsec/generic.nix
> @@ -23,34 +23,58 @@
> [...]
> +, version
> +, url
> +, hash
> +}:
> +
> +let
> +  inherit (stdenv) targetPlatform;
> +  ARCH = if targetPlatform.isArch64 then "arm64" else "x64";

this looks unused
