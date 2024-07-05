From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 05 Jul 2024 06:36:28 +0000
Message-ID: <272380.c2210274592@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2210274592
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the docs

diff
```diff
diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
index 7578d04122ad..95abf7be40e2 100644
--- a/doc/languages-frameworks/gradle.section.md
+++ b/doc/languages-frameworks/gradle.section.md
@@ -136,8 +136,9 @@ The update script flow:
 - Set the `IN_GRADLE_UPDATE_DEPS` environment variable to `1`
 - Run the derivation's `unpackPhase`, `patchPhase`, `configurePhase`
 - Run the derivation's `gradleUpdateScript` (the Gradle setup hook sets
-  it, by default it also runs `preBuild`, `preGradleUpdate` and
-  `postGradleUpdate` hooks)
+  a default value for it, which runs `preBuild`, `preGradleUpdate`
+  hooks, fetches the dependencies using `gradleUpdateTask`, and finally
+  runs the `postGradleUpdate` hook)
 - Finally, store all of the fetched files' hashes in the lockfile. They
   may be `.jar`/`.pom` files from Maven repositories, or they may be
   files otherwise used for building the package.
@@ -172,6 +173,13 @@ The Gradle setup hook accepts the following environment variables:
   package. Defaults to `assemble`.
 - `gradleCheckTask` - the Gradle task to be used for checking the
   package if `doCheck` is set to `true`. Defaults to `test`.
+- `gradleUpdateTask` - the Gradle task to be used for fetching all of
+  the package's dependencies in `gradle.updateDeps`. Defaults to
+  `nixDownloadDeps`.
+- `gradleUpdateScript` - the code to run for fetching all of the
+  package's dependencies in `gradle.updateDeps`. Defaults to running the
+  `preBuild` and `preGradleUpdate` hooks, running the
+  `gradleUpdateTask`, and finally running the `postGradleUpdate` hook.
 - `gradleInitScript` - path to the `--init-script` to pass to Gradle. By
   default, a simple init script that enables reproducible archive
   creation is used.
```
