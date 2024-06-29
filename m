From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Sat, 29 Jun 2024 07:46:42 +0000
Message-ID: <323256.rc1659650159@nixpkgs.nixlore.dev>
In-Reply-To: <323256.rc1659470243@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.rc1659470243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1659650159
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -42,56 +44,69 @@ let
> [...]
> +
> +  # In Nixpkgs, we don't copy the Cargo.lock file from the repo to Nixpkgs'
> +  # repo, but we inherit src, and specify a hash (it is a fixed output
> +  # derivation). `nix-update` and `nixpkgs-update` should be able to catch that
> +  # hash and update it as well when performing updates.
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };

I used the trust-on-first-use method, i.e. set `hash = "";`, build, and get the hash from the error. There might be a more elegant way that I don't know of.
