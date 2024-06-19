From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clean up cross bootstrapping
Date: Wed, 19 Jun 2024 07:03:13 +0000
Message-ID: <320852.rc1645525717@nixpkgs.nixlore.dev>
In-Reply-To: <320852.patch.51f1ecaa59a3@nixpkgs.nixlore.dev>
References: <320852@nixpkgs.nixlore.dev> <320852.patch.51f1ecaa59a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320852#discussion_r1645525717
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -41,25 +41,43 @@ in lib.init bootStages ++ [
> [...]
> +
> +      cc = null;
> +      hasCC = false;
> +
> +      extraNativeBuildInputs = old.extraNativeBuildInputs
> +        ++ lib.optionals
> +             (hostPlatform.isLinux && !buildPlatform.isLinux)
> +             [ buildPackages.patchelf ]

What's up with this? I know it's just being moved, but who's asking for patchelf on literally everything?
