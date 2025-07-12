From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] writeTextFile: set mainProgram to null for bare executables
Date: Sat, 12 Jul 2025 10:42:04 +0000
Message-ID: <424558.patch.69912a2ed0cc@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558/commits/69912a2ed0cc89e9c3f5d0c2188f352a1cc815aa
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 05c6cbecc6b5..e8c26f256e95 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -134,7 +134,10 @@ rec {
             ;
           passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
           meta =
-            lib.optionalAttrs (executable && matches != null) {
+            lib.optionalAttrs (executable && destination == "") {
+              mainProgram = null;
+            }
+            // lib.optionalAttrs (executable && matches != null) {
               mainProgram = lib.head matches;
             }
             // meta
