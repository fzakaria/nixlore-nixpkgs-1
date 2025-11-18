From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Tue, 18 Nov 2025 12:18:15 +0000
Message-ID: <423867.rc2537939401@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2535299010@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2535299010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2537939401
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  gemset ? import ./gemset.nix,
> +  sources ? lib.importJSON ./sources.json,
> +  unpatchedSource ? fetchFromGitHub {
> +    owner = "Freika";
> +    repo = "dawarich";
> +    tag = sources.version;
> +    inherit (sources) hash;
> +  },

I'm not sure what you mean by inlining. Do you mean putting it into `src.src`? We moved it out so that it can be easily patched if needed: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2532254678
