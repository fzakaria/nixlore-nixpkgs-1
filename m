From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjmap: 0.1.0-unstable-2025-03-06 -> 1.0.1
Date: Wed, 26 Mar 2025 16:31:35 +0000
Message-ID: <393422.patch.457a03403a63@nixpkgs.nixlore.dev>
In-Reply-To: <393422@nixpkgs.nixlore.dev>
References: <393422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393422/commits/457a03403a63003e92a4b94abe847bbea536399c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjmap/package.nix | 38 +++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mj/mjmap/package.nix b/pkgs/by-name/mj/mjmap/package.nix
index b8925073aad2..8bd3d74f477e 100644
--- a/pkgs/by-name/mj/mjmap/package.nix
+++ b/pkgs/by-name/mj/mjmap/package.nix
@@ -2,33 +2,47 @@
   lib,
   buildGoModule,
   fetchFromSourcehut,
-  unstableGitUpdater,
+  scdoc,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
 }:
 
+let
+  version = "1.0.1";
+in
+
 buildGoModule {
   pname = "mjmap";
-  version = "0.1.0-unstable-2025-03-06";
+  inherit version;
 
   src = fetchFromSourcehut {
     owner = "~rockorager";
     repo = "mjmap";
-    rev = "fdc1658f1a3d57594479535692ed06c6e19cc859";
-    hash = "sha256-178S4Y4h31z0OCedS44udxyv8TfgZoDykApg3pX15oQ=";
+    rev = "v${version}";
+    hash = "sha256-VV+bZ01l+uEe3wqdYyVwpzsZJNzoTCD38F6a58dozbg=";
   };
 
-  vendorHash = "sha256-fJuPrzjRH0FpYj2D9CsFdsdzYT0C3/D2PhmJIZTsgfQ=";
+  vendorHash = "sha256-sZsS8q/hkA2T/8QmtKzNof0mzCuWYin227+/7k3XTM0=";
+
+  nativeBuildInputs = [
+    scdoc
+    installShellFiles
+  ];
 
-  installCheckPhase = ''
-    runHook preInstallCheck
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
-    $out/bin/mjmap --version >/dev/null
+  versionCheckProgram = "mjmap";
 
-    runHook postInstallCheck
+  postBuild = ''
+    make mjmap.1
   '';
 
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "v.";
-  };
+  postInstall = ''
+    installManPage mjmap.1
+  '';
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Sendmail‐compatible JMAP client";
