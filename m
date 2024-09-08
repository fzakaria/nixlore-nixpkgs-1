From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Sun, 08 Sep 2024 19:52:27 +0000
Message-ID: <338795.rc1749340823@nixpkgs.nixlore.dev>
In-Reply-To: <338795.patch.5d9936f63772@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev> <338795.patch.5d9936f63772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#discussion_r1749340823
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
> @@ -54,6 +54,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      - current working directory (`./data/postprocess.sh`)
> +      - `$XDG_CONFIG_HOME/megapixels/postprocess.sh`
> +      - SYSCONFDIR (`/etc/megapixels/postprocess.sh`)
> +      - DATADIR (`/usr/share/megapixels/postprocess.sh` on non-NixOS and `/nix/store/hash-megapixels-version/share/megapixels/postprocess.sh` on NixOS)
> +
> +      The Megapixels package itself ships with a postprocessing script in `/nix/store/hash-megapixels-version/share/megapixels/postprocess.sh`.
> +
> +      Megapixels also searches for extra postprocessor scripts in DATADIR (`/usr/share/megapixels/postprocessor.d/` on non-NixOS and `/nix/store/hash-megapixels-version/share/megapixels/postprocessor.d/` on NixOS). This file does not exist on NixOS because Megapixels does not ship with any extra postprocessor scripts.

```suggestion
```
I don't think we should document how megapixels works in nixpkgs since that's more stuff to maintain. The [patch diff](https://github.com/NixOS/nixpkgs/blob/40dc8d7b8cec26ba2857776bb5b43b4b758285ab/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch#L31-L33) does a good job already
