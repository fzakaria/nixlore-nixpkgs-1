From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_13/16]_jujutsu:_don=E2=80=99t_build_crates_without_tests?= =?utf-8?q?_in_`checkPhase`?=
Date: Thu, 05 Sep 2024 03:25:15 +0000
Message-ID: <339702.patch.f3c198260605@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/f3c19826060547ae54f16c0dd1883079a6390325
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index d4a65adaf21f..210c3a1d5476 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -68,6 +68,14 @@ rustPlatform.buildRustPackage {
 
   useNextest = true;
 
+  cargoTestFlags = [
+    # Don’t build the `gen-protos` build tool when running tests.
+    "-p"
+    "jj-lib"
+    "-p"
+    "jj-cli"
+  ];
+
   env = {
     # Disable vendored libraries.
     ZSTD_SYS_USE_PKG_CONFIG = "1";
