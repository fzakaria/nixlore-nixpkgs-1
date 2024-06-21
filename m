From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flatpak: adopt; modernize
Date: Fri, 21 Jun 2024 14:43:56 +0000
Message-ID: <319161.rc1649063432@nixpkgs.nixlore.dev>
In-Reply-To: <319161.patch.0949980cd29f@nixpkgs.nixlore.dev>
References: <319161@nixpkgs.nixlore.dev> <319161.patch.0949980cd29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319161#discussion_r1649063432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -175,37 +188,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +    updateScript = nix-update-script { };
> +
>      tests = {
>        installedTests = nixosTests.installed-tests.flatpak;
>  
>        validate-icon = runCommand "test-icon-validation" { } ''
>          ${finalAttrs.finalPackage}/libexec/flatpak-validate-icon --sandbox 512 512 ${../../../applications/audio/zynaddsubfx/ZynLogo.svg} > "$out"

Maybe we can try switching to `"${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg"` to fix the check.
