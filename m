From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsdgames: fix build
Date: Fri, 03 Jan 2025 10:49:44 +0000
Message-ID: <369352.rc1901669828@nixpkgs.nixlore.dev>
In-Reply-To: <369352.patch.2cb7521505cb@nixpkgs.nixlore.dev>
References: <369352@nixpkgs.nixlore.dev> <369352.patch.2cb7521505cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369352#discussion_r1901669828
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsdgames/package.nix b/pkgs/by-name/bs/bsdgames/package.nix
> @@ -27,13 +28,44 @@ stdenv.mkDerivation rec {
> [...]
> +    })
> +    (fetchpatch {
>        url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/dm-noutmpx.patch";
> -      sha256 = "1k3qp3jj0dksjr4dnppv6dvkwslrgk9c7p2n9vipqildpxgqp7w2";
> +      hash = "sha256-oioJ5M7DAUVzX8k998p2h/APn8azw9Z8txmBuly2ouw=";
> +    })
> +    (fetchpatch {
> +      url = "http://svn.exactcode.de/t2/trunk/package/games/bsd-games/group-games.patch";

Is this thing relevant to us? Our packages cannot set groups, and a module would be another story.
