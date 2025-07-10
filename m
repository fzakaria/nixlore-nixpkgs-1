From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 12:28:45 +0000
Message-ID: <412710.rc2197592235@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196306944@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196306944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2197592235
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "a lightweight way to check for container image updates. written in Rust";
> +    homepage = "https://cup.sergi0g.dev";
> +    license = lib.licenses.agpl3Only;
> +    platforms = lib.platforms.all;

the guidelines state that `meta.platforms` must be set, we don't however have guidelines preferring implicit over explicit. I don't expect users to know that `buildRustPackage` and some other builders set `meta.platforms` while `mkDerivation` does not.
