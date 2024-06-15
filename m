From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makeBinaryWrapper: build static wrappers on static platforms
Date: Sat, 15 Jun 2024 21:10:07 +0000
Message-ID: <320138.patch.51c5dd4dee6b@nixpkgs.nixlore.dev>
In-Reply-To: <320138@nixpkgs.nixlore.dev>
References: <320138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320138/commits/51c5dd4dee6bf148382904ebac85f8780c60fb8b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/make-binary-wrapper/default.nix | 4 +++-
 .../setup-hooks/make-binary-wrapper/make-binary-wrapper.sh    | 1 +
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
index f364dd5de753..bdb2e46b84bf 100644
--- a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
+++ b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
@@ -1,4 +1,5 @@
-{ targetPackages
+{ stdenv
+, targetPackages
 , lib
 , makeSetupHook
 , dieHook
@@ -14,6 +15,7 @@ makeSetupHook {
 
   substitutions = {
     cc = "${cc}/bin/${cc.targetPrefix}cc ${lib.escapeShellArgs (map (s: "-fsanitize=${s}") sanitizers)}";
+    maybeStaticFlag = lib.optionalString stdenv.hostPlatform.isStatic "-static";
   };
 
   passthru = {
diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
index 3948342a36fc..21442fd2fa4c 100644
--- a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
@@ -48,6 +48,7 @@ makeBinaryWrapper() {
 
     makeDocumentedCWrapper "$original" "$@" | \
       @cc@ \
+        @maybeStaticFlag@ \
         -Wall -Werror -Wpedantic \
         -Wno-overlength-strings \
         -Os \
