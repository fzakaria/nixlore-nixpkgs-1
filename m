From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Clean up cross bootstrapping
Date: Thu, 20 Jun 2024 14:43:27 +0000
Message-ID: <320852.rc1647704055@nixpkgs.nixlore.dev>
In-Reply-To: <320852.rc1645525717@nixpkgs.nixlore.dev>
References: <320852@nixpkgs.nixlore.dev> <320852.rc1645525717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320852#discussion_r1647704055
X-GitHub-Login: Ericson2314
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

No idea!
