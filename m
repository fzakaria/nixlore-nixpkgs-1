From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Fri, 16 Feb 2024 09:50:03 +0000
Message-ID: <286124.rc1492214480@nixpkgs.nixlore.dev>
In-Reply-To: <286124.rc1485110899@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev> <286124.rc1485110899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#discussion_r1492214480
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

It’s the same URL & doesn’t support mirroring elsewhere so it’s a bad solution for many applications. The more mirrors we see off Microsoft GitHub, the more resilient the packaging can be from a single source of network failure.
