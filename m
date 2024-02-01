From: "Mario Hros" <966992+k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diffuse: make path to MacOS app bundle absolute in the diffuse CLI script
Date: Thu, 01 Feb 2024 19:37:45 +0000
Message-ID: <285617.patch.b279badb1cea@nixpkgs.nixlore.dev>
In-Reply-To: <285617@nixpkgs.nixlore.dev>
References: <285617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285617/commits/b279badb1ceab811fc6da3942a4f5b69ba6eb0ec
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diffuse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/diffuse/default.nix b/pkgs/applications/misc/diffuse/default.nix
index 78e85d2bdb99..75e5f34174bc 100644
--- a/pkgs/applications/misc/diffuse/default.nix
+++ b/pkgs/applications/misc/diffuse/default.nix
@@ -48,7 +48,7 @@ python3.pkgs.buildPythonApplication rec {
 
   preConfigure = ''
     # app bundle for macos
-    substituteInPlace src/diffuse/meson.build data/icons/meson.build --replace "/Applications" "$out/Applications";
+    substituteInPlace src/diffuse/meson.build data/icons/meson.build src/diffuse/mac-os-app/diffuse-mac.in --replace-fail "/Applications" "$out/Applications";
   '';
 
   mesonFlags = [
