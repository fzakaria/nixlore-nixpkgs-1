From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.a2wsgi: fix build
Date: Sat, 16 Nov 2024 13:38:24 +0000
Message-ID: <355656.rc1844979362@nixpkgs.nixlore.dev>
In-Reply-To: <355656.patch.e8f8fd16e984@nixpkgs.nixlore.dev>
References: <355656@nixpkgs.nixlore.dev> <355656.patch.e8f8fd16e984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355656#discussion_r1844979362
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -93,12 +99,13 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      description = "Swagger/OpenAPI First framework on top of Flask";
>      homepage = "https://github.com/spec-first/connexion";
>      changelog = "https://github.com/spec-first/connexion/releases/tag/${version}";
> -    license = licenses.asl20;
> -    maintainers = [ ];
> +    license = lib.licenses.asl20;
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    badPlatforms = [
      "aarch64-darwin"
      "x86_64-darwin"
    ];
```
I think that this is the recommended way as it gives a clearer message.
Also, could you add a comment stating why we mark it as broken ?
