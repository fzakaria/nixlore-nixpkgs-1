From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.mavenPatchPomHook: init, add to buildMavenPackage
Date: Tue, 12 Nov 2024 14:54:12 +0000
Message-ID: <355153.rc1838246978@nixpkgs.nixlore.dev>
In-Reply-To: <355153.rc1837365686@nixpkgs.nixlore.dev>
References: <355153@nixpkgs.nixlore.dev> <355153.rc1837365686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355153#discussion_r1838246978
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
> @@ -41,6 +44,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      makeSetupHook
> +        {
> +          name = "maven-patch-pom-hook";
> +        }
> +        (substituteAll {
> +          src = ./hooks/patch-pom-hook.sh;
> +          xmlstarlet = lib.getExe xmlstarlet;
> +        });

Based on [this documentation section](https://github.com/NixOS/nixpkgs/blob/df8b26b3f795ed5eef2e98de88fe80efb949eb13/doc/build-helpers/special/makesetuphook.section.md?plain=1#L15-L55) the substitution has a purpose, but could be done in a cleaner way. Hence:

```suggestion
    mavenPatchPomHook =
      makeSetupHook
        {
          name = "maven-patch-pom-hook";
          substitutions = {
            xmlstartlet = lib.getExe xmlstartlet;
          };
        }
        ./hooks/patch-pom-hook.sh;
```
