From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbset: init at 2.1
Date: Fri, 12 Jan 2024 16:59:55 +0000
Message-ID: <280194.rc1450708646@nixpkgs.nixlore.dev>
In-Reply-To: <280194.rc1449245501@nixpkgs.nixlore.dev>
References: <280194@nixpkgs.nixlore.dev> <280194.rc1449245501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280194#discussion_r1450708646
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbset/package.nix b/pkgs/by-name/fb/fbset/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fbset";
> +  version = "2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sudipm-mukherjee";
> +    repo = "fbset";
> +    rev = "debian/${finalAttrs.version}-33";

This package is a bit weird. The upstream repository is no longer online, I'm using the debian maintainer mirror of it.

The debian version scheme goes like `[upstream version]-[debian version for this specific upstream version]`.
Here this is the upstream version `2.1` and it's the 33rd revision of the package. I don't think the debian revision matters much to us, which is why I excluded it from the derivation's version.

(and I don't really expect this package to ever move, the feature set is pretty narrow, and author's website is down).
