From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pinact: prefer finalAttrs
Date: Tue, 20 May 2025 05:42:21 +0000
Message-ID: <408948.patch.b0713aca86c8@nixpkgs.nixlore.dev>
In-Reply-To: <408948@nixpkgs.nixlore.dev>
References: <408948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408948/commits/b0713aca86c8e04e52351846be23d74c95eea5a1
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinact/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index 399c9caee856..0056403c7af7 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -7,18 +7,18 @@
 }:
 
 let
+  mainProgram = "pinact";
+in
+buildGoModule (finalAttrs: {
   pname = "pinact";
   version = "3.1.2";
+
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
     repo = "pinact";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5jJzlMMpfk9fFDoqR0NJNacquZ4Zma0YF/pi80Miv0Y=";
   };
-  mainProgram = "pinact";
-in
-buildGoModule {
-  inherit pname version src;
 
   vendorHash = "sha256-kK4r0mCktlbhJr6iHD0Q/k1DralieN2AUg+zREZ06DA=";
 
@@ -40,7 +40,7 @@ buildGoModule {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version} -X main.commit=v${version}"
+    "-X main.version=${finalAttrs.version} -X main.commit=v${finalAttrs.version}"
   ];
 
   subPackages = [
@@ -51,8 +51,8 @@ buildGoModule {
     inherit mainProgram;
     description = "Pin GitHub Actions versions";
     homepage = "https://github.com/suzuki-shunsuke/pinact";
-    changelog = "https://github.com/suzuki-shunsuke/pinact/releases/tag/v${version}";
+    changelog = "https://github.com/suzuki-shunsuke/pinact/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kachick ];
   };
-}
+})
