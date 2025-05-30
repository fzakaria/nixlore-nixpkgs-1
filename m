From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scom: init at 1.0
Date: Fri, 30 May 2025 11:28:37 +0000
Message-ID: <412311.rc2115745174@nixpkgs.nixlore.dev>
In-Reply-To: <412311.patch.a953086c649a@nixpkgs.nixlore.dev>
References: <412311@nixpkgs.nixlore.dev> <412311.patch.a953086c649a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412311#discussion_r2115745174
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scom/package.nix b/pkgs/by-name/sc/scom/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finaAttrs: {
```
Lets use `finalAttrs` to make it simpler to override (especially with some of the quirks with `src`)
- #315337
