From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silverbullet: add nixos test to passthru.tests
Date: Sun, 04 Aug 2024 21:20:49 +0000
Message-ID: <332337.patch.7b26ee579c44@nixpkgs.nixlore.dev>
In-Reply-To: <332337@nixpkgs.nixlore.dev>
References: <332337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332337/commits/7b26ee579c44887e2e94410d943b5889ba73c24a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silverbullet/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
index dd0c3a310641..5cc2d641d5e7 100644
--- a/pkgs/by-name/si/silverbullet/package.nix
+++ b/pkgs/by-name/si/silverbullet/package.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , deno
 , makeWrapper
+, nixosTests
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "silverbullet";
@@ -27,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) silverbullet;
+  };
+
   meta = {
     changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/website/CHANGELOG.md";
     description = "Open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";
