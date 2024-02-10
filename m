From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Sat, 10 Feb 2024 15:13:11 +0000
Message-ID: <286124.rc1485162094@nixpkgs.nixlore.dev>
In-Reply-To: <286124.rc1485110899@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev> <286124.rc1485110899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#discussion_r1485162094
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
> @@ -1,14 +1,20 @@
> [...]
> -    owner = "martanne";
> -    repo = "abduco";
> -    rev = "8c32909a159aaa9484c82b71f05b7a73321eb491";
> -    sha256 = "0a3p8xljhpk7zh203s75248blfir15smgw5jmszwbmdpy4mqzd53";
> +  src = fetchzip {
> +    urls = [
> +      "https://github.com/${owner}/${name}/archive/${rev}.tar.gz"
> +      "https://git.sr.ht/~${owner}/${name}/archive/${rev}.tar.gz"

This doesn’t make sense to me. Those fetchers do not support mirrors, but the project is mirrored. Both fetchers are just wrappers for the common-denominator of `fetchzip` anyhow which _does_ support mirrors. I have been in situations where I was wanting to hack on a Nix package, but one of the mirrors was down, but multiple mirrors were not specified.
