From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 25 May 2024 11:25:29 +0000
Message-ID: <313152.rc1614594143@nixpkgs.nixlore.dev>
In-Reply-To: <313152.patch.cbb3cec851be@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.patch.cbb3cec851be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1614594143
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -49,6 +49,77 @@ This package calls `maven.buildMavenPackage` to do its work. The primary differe
> [...]
> +feedback cycle and wastes build time resources by executing the build twice.
> +
> +You can use `buildOffline = true` to change the behaviour of the
> +`buildMavenPackage` function to the following:
> +1. Runs `mvn de.qaware.maven:go-offline-maven-plugin:1.2.8:resolve-dependencies
> +   -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}`
> +2. Runs `mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2"
> +   ${mvnParameters}` in the main derivation.

```suggestion
Use `buildOffline = true` to change the behaviour of `buildMavenPackage to the following:
1. Run `mvn de.qaware.maven:go-offline-maven-plugin:1.2.8:resolve-dependencies
   -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}` in the fixed-output derivation.
2. Run `mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2"
   ${mvnParameters}` in the main derivation.
```
