From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asc-key-to-qr-code-gif: move to by-name; cleanup; update to 0-unstable-2019-01-27
Date: Sun, 07 Jul 2024 12:40:48 +0000
Message-ID: <325091.rc1667685821@nixpkgs.nixlore.dev>
In-Reply-To: <325091.patch.5c7eddd332f8@nixpkgs.nixlore.dev>
References: <325091@nixpkgs.nixlore.dev> <325091.patch.5c7eddd332f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325091#discussion_r1667685821
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asc-key-to-qr-code-gif/package.nix b/pkgs/by-name/as/asc-key-to-qr-code-gif/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  postPatch =
> +    let
> +      substitutions =
> +        [
> +          ''--replace-fail "convert" "${lib.getExe imagemagick}"''

This works but I personally find it more confusing, because we rely on the fact that `magick` with no arguments calls `convert`.
