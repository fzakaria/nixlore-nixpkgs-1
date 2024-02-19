From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts: clean up file names
Date: Mon, 19 Feb 2024 18:31:37 +0000
Message-ID: <290000.patch.dfca035a4aaf@nixpkgs.nixlore.dev>
In-Reply-To: <290000@nixpkgs.nixlore.dev>
References: <290000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290000/commits/dfca035a4aaffb6a5e29192ec168906d26c55176
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
index 68a6b989913a..496e87504761 100644
--- a/pkgs/by-name/no/noto-fonts/package.nix
+++ b/pkgs/by-name/no/noto-fonts/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   gitUpdater,
+  rename,
   nixosTests,
   variants ? [ ],
   suffix ? "",
@@ -31,6 +32,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-vhu3jojG6QlgY5gP4bCbpJznsQ1gExAfcRT42FcZUp4=";
   };
 
+  nativeBuildInputs = [
+    rename
+  ];
+
   outputs = [
     "out"
     "megamerge" # Experimental fonts created by merging regular notofonts
@@ -71,7 +76,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           fi
         done
       ''
-  );
+  )
+  + ''
+    rename 's/\[.*\]//' $out/share/fonts/noto/*
+  '';
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "noto-monthly-release-";
