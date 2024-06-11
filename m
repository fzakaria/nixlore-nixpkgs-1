From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/passthru: improve sanctioned use of installCheckPhase
Date: Tue, 11 Jun 2024 15:29:02 +0000
Message-ID: <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
In-Reply-To: <319087@nixpkgs.nixlore.dev>
References: <319087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319087/commits/cf39d24e8afccb55f6d4dd1e73e8a63d1105246b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/passthru.chapter.md | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
index 008b908b2f48..13350fb4533c 100644
--- a/doc/stdenv/passthru.chapter.md
+++ b/doc/stdenv/passthru.chapter.md
@@ -83,7 +83,7 @@ Most programs distributed by Nixpkgs support such a `--version` flag, and succes
 
 ## Checking builds with `installCheckPhase`
 
-When building `git`, a rudimentary test for successful compilation would be running `git --version`:
+When building `git`, a rudimentary test for successful compilation would be running `git --version` with a clean environment:
 
 ```nix
 stdenv.mkDerivation (finalAttrs: {
@@ -94,19 +94,21 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
     echo checking if 'git --version' mentions ${finalAttrs.version}
-    $out/bin/git --version | grep ${finalAttrs.version}
+    env --ignore-environment $out/bin/git --version | grep --silent "${finalAttrs.version}"
     runHook postInstallCheck
   '';
   # ...
 })
 ```
+
+Testing with a clean environment is encouraged to ensure the `bin/` entrypoints are properly wrapped and self-contained, and do not depend on variables like PYTHONPATH and PERL5LIB being configured.
 :::
 
 However, tests that are non-trivial will better fit into `passthru.tests` because they:
 
-- Access the package as consumers would, independently from the environment in which it was built
+- Access the package outputs as any consumer would, with an environment as setup up with either `stdenv` or `environment.systemPackages`, and without temporary build artifacts and state produced in `configurePhase` and `buildPhase`.
 - Can be run and debugged without rebuilding the package, which is useful if that takes a long time
-- Don't add overhad to each build, as opposed to `installCheckPhase`
+- Don't add overhead to each build, as opposed to `installCheckPhase`
 
 It is also possible to use `passthru.tests` to test the version with [`testVersion`](#tester-testVersion).
 
