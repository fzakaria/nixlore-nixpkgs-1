From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeShellApplication: optionally do not inherit PATH
Date: Sun, 16 Feb 2025 07:42:28 +0000
Message-ID: <382507.patch.82b26280e3f2@nixpkgs.nixlore.dev>
In-Reply-To: <382507@nixpkgs.nixlore.dev>
References: <382507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382507/commits/82b26280e3f2b931bfe8fa01c5adda20ba494ac1
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index be67b7b177ac..d2c200d19cec 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -269,6 +269,12 @@ rec {
          Type: AttrSet
        */
       derivationArgs ? { },
+      /*
+         Whether to inherit the current `$PATH` in the script.
+
+         Type: Bool
+      */
+      inheritPath ? true
     }:
     writeTextFile {
       inherit name meta passthru derivationArgs;
@@ -289,7 +295,7 @@ rec {
             runtimeEnv))
       + lib.optionalString (runtimeInputs != [ ]) ''
 
-        export PATH="${lib.makeBinPath runtimeInputs}:$PATH"
+        export PATH="${lib.makeBinPath runtimeInputs}${lib.optionalString inheritPath ":$PATH"}"
       '' + ''
 
         ${text}
