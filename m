From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_darwin.apple=5Fsdk=5F11=5F0.callPackage:_fix_eval_o?= =?utf-8?q?n_non=E2=80=90Darwin?=
Date: Wed, 16 Oct 2024 19:34:47 +0000
Message-ID: <349117.patch.af876a3d24ab@nixpkgs.nixlore.dev>
In-Reply-To: <349117@nixpkgs.nixlore.dev>
References: <349117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349117/commits/af876a3d24ab01877e20fc7bc8ebded3d3eb52a9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk-11.0/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index 889f484b0475..c3547aae44ed 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -277,7 +277,9 @@ stdenvs
   ] mkStub;
 
   callPackage = newScope (
-    lib.optionalAttrs stdenv.isDarwin stdenvs // { inherit (pkgs.darwin.apple_sdk_11_0) rustPlatform; }
+    lib.optionalAttrs stdenv.hostPlatform.isDarwin (
+      stdenvs // { inherit (pkgs.darwin.apple_sdk_11_0) rustPlatform; }
+    )
   );
 
   rustPlatform =
