From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: include all official mirrors
Date: Thu, 17 Apr 2025 20:13:53 +0000
Message-ID: <396510.rc2049586947@nixpkgs.nixlore.dev>
In-Reply-To: <396510.rc2049563448@nixpkgs.nixlore.dev>
References: <396510@nixpkgs.nixlore.dev> <396510.rc2049563448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396510#discussion_r2049586947
X-GitHub-Login: toastal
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

It’s just a big wrapper to handle private repos & extra less-used features. Any trade-off is not worth it since you lose the ability to have a mirror which is more important—especially since those extra features are not needed here.
