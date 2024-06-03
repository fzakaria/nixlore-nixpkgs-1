From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: fix build on x86_64-darwin
Date: Mon, 03 Jun 2024 16:30:09 +0000
Message-ID: <316950.rc1624748309@nixpkgs.nixlore.dev>
In-Reply-To: <316950.patch.95a07b0be28e@nixpkgs.nixlore.dev>
References: <316950@nixpkgs.nixlore.dev> <316950.patch.95a07b0be28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316950#discussion_r1624748309
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -1,10 +1,18 @@
> [...]
>  , difftastic
>  }:
>  
> +let
> +  mimallocPatch = fetchpatch {
> +    name = "fix-build-on-macos-releases.patch";
> +    url = "https://github.com/microsoft/mimalloc/commit/40e0507a5959ee218f308d33aec212c3ebeef3bb.patch";
> +    sha256 = "sha256-DK0LqsVXXiEVQSQCxZ5jyZMg0UJJx9a/WxzCroYSHZc=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
