From: "jansol" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vale-ls: skip arch tests on aarch64-linux
Date: Mon, 15 Apr 2024 21:23:06 +0000
Message-ID: <304375.patch.8016b6d8cceb@nixpkgs.nixlore.dev>
In-Reply-To: <304375@nixpkgs.nixlore.dev>
References: <304375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304375/commits/8016b6d8cceb20fc1e5341306ede9031ab313d65
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests don't recognize that platform

Co-authored-by: Olivia Crain <olivia@olivia.dev>
---
 pkgs/by-name/va/vale-ls/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
index bad9963d35a3..2837402528bd 100644
--- a/pkgs/by-name/va/vale-ls/package.nix
+++ b/pkgs/by-name/va/vale-ls/package.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , fetchFromGitHub
 , makeWrapper
 , rustPlatform
@@ -26,9 +27,13 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [ openssl ];
 
-  # The following tests are reaching to the network.
   checkFlags = [
+    # The following tests are reaching to the network.
     "--skip=vale::tests"
+  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
+    # This test does not account for the existence of aarch64-linux machines,
+    # despite upstream shipping artifacts for that architecture
+    "--skip=utils::tests::arch"
   ];
 
   env.OPENSSL_NO_VENDOR = true;
