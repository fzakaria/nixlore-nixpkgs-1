From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 25 May 2024 11:13:55 +0000
Message-ID: <313152.rc1614588609@nixpkgs.nixlore.dev>
In-Reply-To: <313152.patch.cbb3cec851be@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.patch.cbb3cec851be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1614588609
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -49,6 +49,77 @@ This package calls `maven.buildMavenPackage` to do its work. The primary differe
> [...]
> +### Offline build {#maven-offline-build}
> +
> +The default behaviour of the `buildMavenPackage` does the following:
> +
> +1. Runs `mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}` in the
> +   `fetchedMavenDeps` fixed output derivation.
> +2. Runs `mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2"
> +   ${mvnParameters}` again in the main derivation.

```suggestion
1. Run `mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}` in the
   `fetchedMavenDeps` [fixed-output derivation](https://nixos.org/manual/nix/stable/glossary.html#gloss-fixed-output-derivation).
2. Run `mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2"
   ${mvnParameters}` again in the main derivation.
```
