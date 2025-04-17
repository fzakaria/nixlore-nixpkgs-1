From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: include all official mirrors
Date: Thu, 17 Apr 2025 20:49:25 +0000
Message-ID: <396510.rc2049628908@nixpkgs.nixlore.dev>
In-Reply-To: <396510.rc2049563448@nixpkgs.nixlore.dev>
References: <396510@nixpkgs.nixlore.dev> <396510.rc2049563448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396510#discussion_r2049628908
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
> @@ -17,10 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  src = fetchFromGitHub {
> -    owner = "libcdio";
> -    repo = "libcdio";
> -    tag = finalAttrs.version;
> +  src = fetchzip {
> +    urls = [
> +      "https://github.com/libcdio/libcdio/archive/refs/tags/${finalAttrs.version}.tar.gz"
> +      "https://git.savannah.gnu.org/cgit/libcdio.git/snapshot/libcdio-${finalAttrs.version}.tar.gz"

The hashes won't change, so @toastal is right here, but see https://github.com/NixOS/nixpkgs/pull/396510#pullrequestreview-2776895001 for why this is still a bad idea.
