From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 25 May 2024 11:25:51 +0000
Message-ID: <313152.rc1614594306@nixpkgs.nixlore.dev>
In-Reply-To: <313152.patch.cbb3cec851be@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.patch.cbb3cec851be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1614594306
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -49,6 +49,77 @@ This package calls `maven.buildMavenPackage` to do its work. The primary differe
> [...]
> +1. Runs `mvn de.qaware.maven:go-offline-maven-plugin:1.2.8:resolve-dependencies
> +   -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}`
> +2. Runs `mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2"
> +   ${mvnParameters}` in the main derivation.
> +
> +As a result, all dependencies are downloaded in step 1 and the tests are
> +executed in step 2. A failing test only triggers a rebuild of step 2 as it can
> +reuse the dependencies of step 1 because they have not changed.

```suggestion
As a result, all dependencies are downloaded in step 1 and the tests are executed in step 2.
A failing test only triggers a rebuild of step 2 as it can reuse the dependencies of step 1 because they have not changed.
```
