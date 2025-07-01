From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: run tests in a passthru
Date: Tue, 01 Jul 2025 12:30:16 +0000
Message-ID: <421459.rc2177485535@nixpkgs.nixlore.dev>
In-Reply-To: <421459.patch.3a661a77f76e@nixpkgs.nixlore.dev>
References: <421459@nixpkgs.nixlore.dev> <421459.patch.3a661a77f76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421459#discussion_r2177485535
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -174,6 +179,14 @@ buildDotnetModule (finalAttrs: {
>      runHook postInstallCheck
>    '';
>  
> +  passthru.tests = {
> +    # Build the package and run `dotnet test`
> +    app = finalAttrs.finalPackage.overrideAttrs {
> +      pname = "${finalAttrs.pname}-tested";

Is it possible to test without changing the `pname`? That doesn't seem relevant to the test.
