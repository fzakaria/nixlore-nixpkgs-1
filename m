From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ravedude: ensure avrdude is in the PATH
Date: Sun, 26 Nov 2023 17:52:23 +0000
Message-ID: <270209.patch.276846c330ab@nixpkgs.nixlore.dev>
In-Reply-To: <270209@nixpkgs.nixlore.dev>
References: <270209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270209/commits/276846c330ab09492f04296fc993405162860592
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ravedude attempts to execute `avrdude` from the current `PATH` and
unless the user has separately installed `avrdude`, that will fail.
---
 pkgs/development/tools/rust/ravedude/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
index 1e6997065359..b4301e9051ac 100644
--- a/pkgs/development/tools/rust/ravedude/default.nix
+++ b/pkgs/development/tools/rust/ravedude/default.nix
@@ -3,6 +3,8 @@
 , fetchCrate
 , pkg-config
 , udev
+, avrdude
+, makeBinaryWrapper
 , nix-update-script
 , testers
 , ravedude
@@ -19,10 +21,14 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-HeFmQsgr6uHrWi6s5sMQ6n63a44Msarb5p0+wUzKFkE=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config makeBinaryWrapper ];
 
   buildInputs = [ udev ];
 
+  postInstall = ''
+    wrapProgram $out/bin/ravedude --suffix PATH : ${lib.makeBinPath [ avrdude ]}
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
     tests.version = testers.testVersion {
