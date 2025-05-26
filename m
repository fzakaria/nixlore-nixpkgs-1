From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Mon, 26 May 2025 17:12:18 +0000
Message-ID: <390706.rc2107668122@nixpkgs.nixlore.dev>
In-Reply-To: <390706.rc2107650465@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.rc2107650465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r2107668122
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -118,6 +124,20 @@ stdenv.mkDerivation rec {
> [...]
> +    # Backport that can be removed once ROOT is updated to 6.38.00
> +    (fetchpatch {
> +      url = "https://github.com/root-project/root/commit/8f21acb.patch";
> +      hash = "sha256-xo3BbaJRyW4Wy2eVuX1bY3FFH7Jm3vN2ZojMsVNIK2I=";
> +    })
> +    # Revert because it introduces usage of the xcrun executable from xcode:
> +    (fetchpatch {
> +      url = "https://github.com/root-project/root/commit/6bd0dba.patch";

Right, better to be explicit
