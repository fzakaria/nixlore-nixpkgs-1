From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gurk-rs: add nix-update-script
Date: Tue, 24 Dec 2024 16:06:30 +0000
Message-ID: <367951.patch.2af9866791b8@nixpkgs.nixlore.dev>
In-Reply-To: <367951@nixpkgs.nixlore.dev>
References: <367951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367951/commits/2af9866791b897ef4ccd2692a14489d75cc7e9be
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/gurk-rs/default.nix          | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
index 58bf7dca9ad5..26c351da1f5a 100644
--- a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
@@ -9,6 +9,7 @@
   openssl,
   pkg-config,
   versionCheckHook,
+  nix-update-script,
   gurk-rs,
 }:
 
@@ -56,6 +57,8 @@ rustPlatform.buildRustPackage rec {
   versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
   versionCheckProgramArg = [ "--version" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Signal Messenger client for terminal";
     mainProgram = "gurk";
