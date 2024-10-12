From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc/build-helpers/testers.chapter.md: expand testVersion
Date: Sat, 12 Oct 2024 02:19:44 +0000
Message-ID: <348025.patch.ef4531d58347@nixpkgs.nixlore.dev>
In-Reply-To: <348025@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025/commits/ef4531d58347fb619accbc8f262605e0738e6b26
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/testers.chapter.md | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 5c1b704655cf..dfea5048ef85 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -169,15 +169,23 @@ The build will fail if `shellcheck` finds any issues.
 
 Checks that the output from running a command contains the specified version string in it as a whole word.
 
-NOTE: In most cases, [`versionCheckHook`](#versioncheckhook) should be preferred, but this function is provided and documented here anyway. The motivation for adding either tests would be:
+Note: Given the current limitations of Nixpkgs's tooling and CI, `versionCheckHook` fits better than `testers.testVersion` in most of typical situations.
 
-- Catch dynamic linking errors and such and missing environment variables that should be added by wrapping.
-- Probable protection against accidentally building the wrong version, for example when using an "old" hash in a fixed-output derivation.
+Although being very simple and naive, this test is useful:
+
+- It assures the main program can run.
+- It brings awareness to dynamic linking errors, missing or malformed environment variables and other runtime errors.
+- It provides a minor protection against fixed-output hash errors that usually happen when forgetting to update hashes.
+
+By default, the command to be run will be inferred from the given `package` attribute: it will check `meta.mainProgram` first, falling back to `pname` or `name`.
 
-By default, the command to be run will be inferred from the given `package` attribute:
-it will check `meta.mainProgram` first, and fall back to `pname` or `name`.
 The default argument to the command is `--version`, and the version to be checked will be inferred from the given `package` attribute as well.
 
+Note: see also:
+
+- [`versionCheckHook`](#versioncheckhook), an independent hook with similar functionality.
+  - [A comparison between both](#versioncheckhook-comparison-testversion).
+
 :::{.example #ex-testversion-hello}
 
 # Check a program version using all the default values
