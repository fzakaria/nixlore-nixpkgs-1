From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusc-sh: init at 1.0.2
Date: Mon, 16 Oct 2023 16:54:57 +0000
Message-ID: <261434.rc1360973530@nixpkgs.nixlore.dev>
In-Reply-To: <261434.patch.827d4dd9ae69@nixpkgs.nixlore.dev>
References: <261434@nixpkgs.nixlore.dev> <261434.patch.827d4dd9ae69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261434#discussion_r1360973530
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tusc-sh/package.nix b/pkgs/by-name/tu/tusc-sh/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

You can use

```nix
stdenvNoCC.mkDerivation (finalAttrs: {
  src = {
    rev = "v${finalAttrs.version}";
  }
})
```
to avoid `rec`.
