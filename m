From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsboat: Only install useful binaries in package
Date: Mon, 23 Dec 2024 14:33:37 +0000
Message-ID: <367657.patch.5bf9e8fd840b@nixpkgs.nixlore.dev>
In-Reply-To: <367657@nixpkgs.nixlore.dev>
References: <367657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367657/commits/5bf9e8fd840bf3f87aa72b35f7017ae02faf0ccc
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newsboat/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/newsboat/package.nix b/pkgs/by-name/ne/newsboat/package.nix
index 5c6bfcfd8852..f2bff0839b53 100644
--- a/pkgs/by-name/ne/newsboat/package.nix
+++ b/pkgs/by-name/ne/newsboat/package.nix
@@ -99,6 +99,13 @@ rustPlatform.buildRustPackage rec {
     updateScript = nix-update-script { };
   };
 
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 newsboat $out/bin/newsboat
+    install -Dm755 podboat $out/bin/podboat
+    runHook postInstall
+  '';
+
   meta = {
     homepage = "https://newsboat.org/";
     changelog = "https://github.com/newsboat/newsboat/blob/${src.rev}/CHANGELOG.md";
