From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82Extensions.zstd: init at 0.13.3
Date: Sun, 04 Feb 2024 18:58:11 +0000
Message-ID: <286337.rc1477421986@nixpkgs.nixlore.dev>
In-Reply-To: <286337.patch.8d83f2153cee@nixpkgs.nixlore.dev>
References: <286337@nixpkgs.nixlore.dev> <286337.patch.8d83f2153cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286337#discussion_r1477421986
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/zstd/default.nix b/pkgs/development/php-packages/zstd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  inherit version;
> +  pname = "zstd";
> +
> +  src = fetchFromGitHub {
> +    owner = "kjdev";
> +    repo = "php-ext-zstd";
> +    rev = version;
> +    sha256 = "sha256-jEuL93ScF0/FlfUvib6uZafOkIe0+VkWV/frpSjTkvY=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
