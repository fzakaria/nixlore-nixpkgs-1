From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libskk: fix parse error
Date: Mon, 11 Nov 2024 02:03:48 +0000
Message-ID: <355005.rc1835870684@nixpkgs.nixlore.dev>
In-Reply-To: <355005.patch.383cc6d6234f@nixpkgs.nixlore.dev>
References: <355005@nixpkgs.nixlore.dev> <355005.patch.383cc6d6234f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355005#discussion_r1835870684
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libskk/package.nix b/pkgs/by-name/li/libskk/package.nix
> @@ -14,6 +14,15 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # fix parse error in default.json
> +    # https://github.com/ueno/libskk/pull/90
> +    (fetchpatch {
> +      url = "https://github.com/ueno/libskk/commit/2382ebedc8dca88e745d223ad7badb8b73bbb0de.diff";
> +      sha256 = "sha256-e1bKVteNjqmr40XI82Qar63LXPWYIfnUVlo5zQSkPNw=";

```suggestion
      hash = "sha256-e1bKVteNjqmr40XI82Qar63LXPWYIfnUVlo5zQSkPNw=";
```
nitpick
We should use `hash` instead of `sha256`, but we can fix it treewide and leave it as is for now.
(It is a waste of time to spend another 10+ hours ofborg eval.🙃)
