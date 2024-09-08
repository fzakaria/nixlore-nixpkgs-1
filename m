From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Sun, 08 Sep 2024 19:53:56 +0000
Message-ID: <338795.rc1749341180@nixpkgs.nixlore.dev>
In-Reply-To: <338795.patch.5d9936f63772@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev> <338795.patch.5d9936f63772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#discussion_r1749341180
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
> @@ -54,6 +54,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      - DATADIR (`/usr/share/megapixels/postprocess.sh` on non-NixOS and `/nix/store/hash-megapixels-version/share/megapixels/postprocess.sh` on NixOS)
> +
> +      The Megapixels package itself ships with a postprocessing script in `/nix/store/hash-megapixels-version/share/megapixels/postprocess.sh`.
> +
> +      Megapixels also searches for extra postprocessor scripts in DATADIR (`/usr/share/megapixels/postprocessor.d/` on non-NixOS and `/nix/store/hash-megapixels-version/share/megapixels/postprocessor.d/` on NixOS). This file does not exist on NixOS because Megapixels does not ship with any extra postprocessor scripts.
> +
> +      This patch modifies Megapixels to also search for `postprocessor.d/` in `/run/current-system/sw/share/megapixels/postprocessor.d/` instead of `/nix/store/hash-megapixels-version/share/megapixels/postprocessor.d/` as the latter path never exists.
> +      This makes Megapixels behave more like it does on other distributions where one can install other postprocessors like `postprocessd` globally and have Megapixels be able to use these extra postprocessors.

```suggestion
```
If we add a comment it should provide new information not present in the patch already. The second part shouldn't be necessary since we [usually](https://github.com/NixOS/nixpkgs/commit/2b891a2cb6b5689b0b36cd75cc7387497d933f1e) [patch](https://github.com/NixOS/nixpkgs/commit/35279a22be2a7b77aac802b54d6542733c7ebfce) these things in nixpkgs
