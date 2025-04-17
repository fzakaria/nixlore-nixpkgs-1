From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: include all official mirrors
Date: Thu, 17 Apr 2025 21:10:20 +0000
Message-ID: <396510.rc2049653966@nixpkgs.nixlore.dev>
In-Reply-To: <396510.rc2049563448@nixpkgs.nixlore.dev>
References: <396510@nixpkgs.nixlore.dev> <396510.rc2049563448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396510#discussion_r2049653966
X-GitHub-Login: SuperSandro2000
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

Oh derp. The hash of the archive is not stable but since we unpack it, it is not a problem since the content is.
