From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Fri, 14 Feb 2025 09:55:29 +0000
Message-ID: <376156.rc1955867940@nixpkgs.nixlore.dev>
In-Reply-To: <376156.patch.a40c55f88f8e@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.patch.a40c55f88f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1955867940
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -105,142 +78,157 @@ stdenv.mkDerivation (
> [...]
> +      writableTmpDirAsHomeHook
> +    ]
> +    ++ lib.optionals hostPlatform.isLinux [
> +      copyDesktopItems
> +      makeWrapper
> +    ];
> +
> +  env.CI = "1";

Optional: Would be nice to have a comment about this.
