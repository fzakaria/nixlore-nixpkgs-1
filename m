From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Sun, 16 Feb 2025 06:59:48 +0000
Message-ID: <381668.rc1957255588@nixpkgs.nixlore.dev>
In-Reply-To: <381668.rc1957253926@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev> <381668.rc1957253926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#discussion_r1957255588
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

> Indeed there is some inconsistency here... Maybe we simply drop this `longDescription`? This now just adds noise to the consumer. With the `pkgs/by-name/` stubs we can achieve full backward compatibility, so we just keep the long names (`tectonic-unwrapped`, `biber-for-tectonic`) as "public interfaces"?

OK that's fine with me :).
