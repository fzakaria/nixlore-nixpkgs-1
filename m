From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: Remove usage of finalAttrs.pname
Date: Tue, 03 Jun 2025 16:27:53 +0000
Message-ID: <413359.rc2124378555@nixpkgs.nixlore.dev>
In-Reply-To: <413359.patch.90c03df84e12@nixpkgs.nixlore.dev>
References: <413359@nixpkgs.nixlore.dev> <413359.patch.90c03df84e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413359#discussion_r2124378555
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -27,14 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        runtimeInputs = [
>          nix
>          jq
>          gnugrep
>        ];
>        runtimeEnv = {
> -        PNAME = finalAttrs.pname;
> +        PNAME = "podman-desktop";

I intended to use this approach only where it's clearly dependent on `pname`. I don't think it applies to cases like `repo = pname`, which aren't essentially the same. Why should we avoid it then?
