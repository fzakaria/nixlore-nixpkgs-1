From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/25] bundler: 2.5.22 -> 2.6.2
Date: Mon, 27 Jan 2025 21:49:49 +0000
Message-ID: <377415.patch.77e4ac8216d9@nixpkgs.nixlore.dev>
In-Reply-To: <377415@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415/commits/77e4ac8216d95328c12351519f628b7be6777fed
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bundler/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
index d6fdf014474d..b916a85837a4 100644
--- a/pkgs/by-name/bu/bundler/package.nix
+++ b/pkgs/by-name/bu/bundler/package.nix
@@ -5,20 +5,28 @@
   writeScript,
   testers,
   bundler,
+  versionCheckHook,
 }:
 
 buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "bundler";
-  version = "2.5.22";
-  source.sha256 = "sha256-dj8w1ZjuWHQu6ikoWHVDXqciIY1N8UneNbzjfALOlo4=";
+  version = "2.6.2";
+  source.sha256 = "sha256-S4l1bhsFOQ/2eEkRGaEPCXOiBFzJ/LInsCqTlrKPfXQ=";
   dontPatchShebangs = true;
 
   postFixup = ''
-    sed -i -e "s/activate_bin_path/bin_path/g" $out/bin/bundle
+    substituteInPlace $out/bin/bundle --replace-fail "activate_bin_path" "bin_path"
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/bundler";
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
   passthru = {
     updateScript = writeScript "gem-update-script" ''
       #!/usr/bin/env nix-shell
@@ -36,12 +44,12 @@ buildRubyGem rec {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Manage your Ruby application's gem dependencies";
     homepage = "https://bundler.io";
     changelog = "https://github.com/rubygems/rubygems/blob/bundler-v${version}/bundler/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ anthonyroussel ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
     mainProgram = "bundler";
   };
 }
