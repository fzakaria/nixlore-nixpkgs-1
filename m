From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: Add `overrideMavenAttrs` function and `buildOffline` documentation
Date: Sat, 25 May 2024 11:24:22 +0000
Message-ID: <313152.rc1614593603@nixpkgs.nixlore.dev>
In-Reply-To: <313152.patch.cbb3cec851be@nixpkgs.nixlore.dev>
References: <313152@nixpkgs.nixlore.dev> <313152.patch.cbb3cec851be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313152#discussion_r1614593603
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -49,6 +49,77 @@ This package calls `maven.buildMavenPackage` to do its work. The primary differe
> [...]
> +   `fetchedMavenDeps` fixed output derivation.
> +2. Runs `mvn package -o -nsu "-Dmaven.repo.local=$mvnDeps/.m2"
> +   ${mvnParameters}` again in the main derivation.
> +
> +As a result, tests are run twice which also means that a failing test
> +triggers a new build of the fixed output derivation which re-downloads all
> +dependencies again. For bigger Maven projects, this might lead to a slow
> +feedback cycle and wastes build time resources by executing the build twice.

```suggestion
As a result, tests are run twice.
This also means that a failing test will trigger a new attempt to realise the fixed-output derivation, which in turn downloads all dependencies again.
For bigger Maven projects, this might lead to a long feedback cycle. 
```
