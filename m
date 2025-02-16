From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Sun, 16 Feb 2025 06:47:00 +0000
Message-ID: <381668.rc1957253926@nixpkgs.nixlore.dev>
In-Reply-To: <381668.patch.45726efcc886@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev> <381668.patch.45726efcc886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#discussion_r1957253926
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tectonic/package.nix b/pkgs/by-name/te/tectonic/package.nix
> @@ -53,6 +53,14 @@ symlinkJoin {
> [...]
> +    longDescription =
> +      (tectonic.unwrapped.longDescription or "")
> +      + ''
> +        Note that:
> +        - `tectonic` by default provides `tectonic` bundled with the compatible `biber`
> +        - `tectonic.biber` is the compatible `biber` executable
> +        - `tectonic.unwrapped` provides the unwrapped `tectonic` package
> +      '';

Hmm OK I guess this is good, but it is slightly confusing that in a search you'd encounter both the mention of `tectonic.{biber,unwrapped}` here and (with or without aliases enabled) also `biber-for-tectonic` and `tectonic-unwrapped`? You'd encounter them both in `nix search` and search.nixos.org . Since `nix search` doesn't show `longDescription`s but does show aliases (by default), and search.nixos.org doesn't show aliases but does show `longDescription`s, perhaps we should go after all with an alias, even with a warning?
