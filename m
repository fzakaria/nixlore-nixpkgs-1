From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: fix build against curl-8.4
Date: Thu, 26 Oct 2023 05:43:27 +0000
Message-ID: <263450.rc1372611599@nixpkgs.nixlore.dev>
In-Reply-To: <263450.patch.655c9741143c@nixpkgs.nixlore.dev>
References: <263450@nixpkgs.nixlore.dev> <263450.patch.655c9741143c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263450#discussion_r1372611599
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/warzone2100/default.nix b/pkgs/games/warzone2100/default.nix
> @@ -53,6 +54,16 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Upstream patch for curl-8.4 support,
> +    # TODO: remove on next release.
> +    (fetchpatch {
> +      name = "curl-8.4.patch";
> +      url = "https://github.com/Warzone2100/warzone2100/commit/df072b0d910ab7ded37b737e8dcc297bfccf6f6b.patch";

> Upstream patch

> This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository.

Where did you find the patch?
