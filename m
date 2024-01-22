From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Mon, 22 Jan 2024 13:03:35 +0000
Message-ID: <281858.rc1461833853@nixpkgs.nixlore.dev>
In-Reply-To: <281858.rc1460717117@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.rc1460717117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1461833853
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/40.nix b/pkgs/development/python-modules/cryptography/40.nix
> @@ -0,0 +1,112 @@
> [...]
> +}:
> +
> +let
> +  cryptography-vectors = callPackage ./40_vectors.nix { };
> +in
> +buildPythonPackage rec {
> +  pname = "cryptography";
> +  version = "40.0.1"; # Also update the hash in vectors.nix

Only `40.0.1` was in nixpkgs, so I picked the version that was known to work there. The only thing `40.0.2` has on its changelog is compatibility with a newer version of LibreSSL, which is not important to the backports for Ceph, and I'd prefer to change as little as possible.
