From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Sat, 09 Aug 2025 16:28:09 +0000
Message-ID: <405600.rc2264846201@nixpkgs.nixlore.dev>
In-Reply-To: <405600.rc2264833795@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev> <405600.rc2264833795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#discussion_r2264846201
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -0,0 +1,136 @@
> [...]
> +			if [ -z "$remote" ]; then
> +				remote="$1"
> +				shift
> +			elif [ -z "$state" ]; then
> +				state="$1"
> +				shift
> +			elif [ -z "$exp_hash" ]; then
> +				hash="$1"

From my Fish shell history, I found this where `nix-prefetch-git` just calls its JSON output `hash`. I can’t say I have any authority on the naming, unless I saw something specific (like the Pijul’s use of `remote`, _not_ `url`). Clearly it can be whatever name someone suggests.

```json
{
  "url": "https://github.com/MatthewFluet/tree-sitter-sml.git",
  "rev": "340dbd3a3b72d5e71ecd0853add2c482cb914275",
  "date": "2022-07-29T10:41:37-04:00",
  "path": "/nix/store/c1szalvblwjmdcp7dg3zmyd660482inq-tree-sitter-sml-340dbd3",
  "sha256": "1fri0jmjsjmqhw26hqzfzcqinv5a507li1xhivkhikdh8mlp2w6d",
  "hash": "sha256-zXBxaUWwzQjnjrCHSA8oqmwbMfvuY2gEh7hKLasEMbs=",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "fetchTags": false,
  "leaveDotGit": false
}
```
