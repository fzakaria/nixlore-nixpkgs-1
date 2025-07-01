From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: run tests in a passthru
Date: Tue, 01 Jul 2025 12:39:50 +0000
Message-ID: <421459.rc2177504998@nixpkgs.nixlore.dev>
In-Reply-To: <421459.rc2177485535@nixpkgs.nixlore.dev>
References: <421459@nixpkgs.nixlore.dev> <421459.rc2177485535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421459#discussion_r2177504998
X-GitHub-Login: MattSturgeon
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

It isn't part of the test; it defines the _name of_ the test.

More specifically, it affects the name of the test derivation that we build.

```
# With the overridden pname:
$ nix-build -A nexusmods-app.tests
/nix/store/2vprpwcp9n910l0kys4bj9jh86gqvxz5-nexusmods-app-tested-0.12.3

# Without the overridden pname:
$ nix-build -A nexusmods-app.tests
/nix/store/v190zq8whxw3rpjrxxvs8xfhlcnqcrr3-nexusmods-app-0.12.3
```
