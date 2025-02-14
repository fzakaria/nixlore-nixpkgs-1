From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle: init-deps.gradle should be dropped on favor of `--write-verification-metadata`
Date: Fri, 14 Feb 2025 07:37:49 +0000
Message-ID: <381969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381969
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `init-deps.gradle` script - while being a clever way for resolving all dependencies - has some limitations:

- it downloads way too much for modularized projects if only a subtree is build. It also downloads all build plugins even the ones not required for building the output artifact
- It's not configuration cache compatible. If a build configured `org.gradle.configuration-cache=true` in Gradle properties it will result in an error saying:

```shell
* What went wrong:
Execution failed for task ':backend:nixDownloadDeps'.
> Could not get unknown property 'configurations' for task ':backend:nixDownloadDeps' of type org.gradle.api.DefaultTask.
```

- There's no way of injecting additional command line parameters, such as `--no-configuration-cache`
- It's not compatible with isolated projects which will force even more restrictions than configuration cache.

Instead of registering dedicated tasks that force a dependency download for all subprojects and all build scripts, the dependency download should better make use of [dependency verification](https://docs.gradle.org/current/userguide/dependency_verification.html) in order to for a download of all dependencies.

/cc @liff @lorenzleutgeb @chayleaf @FliegendeWurst @Infinidoge @tomodachi94

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381969
