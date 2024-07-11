From: "cvoges12" <vogesclayton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inter-nerdfont: init at 4.0
Date: Thu, 11 Jul 2024 14:45:10 +0000
Message-ID: <326328.patch.d763a899fcad@nixpkgs.nixlore.dev>
In-Reply-To: <326328@nixpkgs.nixlore.dev>
References: <326328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326328/commits/d763a899fcadce8442abc96bf12b57751ddfd7fe
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding NerdFont patch of Inter to nixpkgs.
---
 maintainers/maintainer-list.nix            |  6 ++++
 pkgs/data/fonts/inter-nerdfont/default.nix | 39 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/data/fonts/inter-nerdfont/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 01211d6d7be8..d7c589dee7bb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4217,6 +4217,12 @@
     name = "Serg Nesterov";
     keys = [ { fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C"; } ];
   };
+  cvoges12 = {
+    email = "vogesclayton@gmail.com";
+    github = "cvoges12";
+    githubId = 38054771;
+    name = "Claton Voges";
+  };
   cwoac = {
     email = "oliver@codersoffortune.net";
     github = "cwoac";
diff --git a/pkgs/data/fonts/inter-nerdfont/default.nix b/pkgs/data/fonts/inter-nerdfont/default.nix
new file mode 100644
index 000000000000..7f87791a7a85
--- /dev/null
+++ b/pkgs/data/fonts/inter-nerdfont/default.nix
@@ -0,0 +1,39 @@
+{ lib, pkgs, stdenvNoCC, fetchzip }:
+
+let
+  version = "4.0";
+in stdenvNoCC.mkDerivation {
+  pname = "inter-nerdfont";
+  inherit version;
+
+  src = fetchzip {
+    url = "https://github.com/rsms/inter/releases/download/v${version}/Inter-${version}.zip";
+    stripRoot = false;
+    hash = "sha256-hFK7xFJt69n+98+juWgMvt+zeB9nDkc8nsR8vohrFIc=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    nerd-font-patcher Inter.ttc
+    cp 'Inter Nerd Font.ttc' $out/share/fonts/truetype/InterNerdFont.tcc
+    cp *.ttf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  buildInputs = builtins.attrValues {
+    inherit (pkgs)
+      fontforge
+      nerd-font-patcher;
+  };
+
+  meta = {
+    homepage = "https://gitlab.com/mid_os/inter-nerdfont";
+    description = "A NerdFont patch of the Inter font";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.cvoges12 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3c750a4121a..6ceb81e74486 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28928,6 +28928,8 @@ with pkgs;
 
   inter = callPackage ../data/fonts/inter { };
 
+  inter-nerdfont = callPackage ../data/fonts/inter-nerdfont { };
+
   open-fonts = callPackage ../data/fonts/open-fonts { };
 
   scientifica = callPackage ../data/fonts/scientifica { };
