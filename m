From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: include all official mirrors
Date: Thu, 17 Apr 2025 20:10:30 +0000
Message-ID: <396510.rc2049581024@nixpkgs.nixlore.dev>
In-Reply-To: <396510.rc2049563448@nixpkgs.nixlore.dev>
References: <396510@nixpkgs.nixlore.dev> <396510.rc2049563448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396510#discussion_r2049581024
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

If it isn’t “stable”, then why is the Nixpkgs fetcher literally using fetchzip with the same URL for public repos? https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix#L143

I have a hunch you are wrong.
