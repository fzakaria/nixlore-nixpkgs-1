From: "David Reiss" <dnr@dnr.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporalite: remove
Date: Wed, 25 Jun 2025 23:09:25 +0000
Message-ID: <420067.patch.18c8e8fc8299@nixpkgs.nixlore.dev>
In-Reply-To: <420067@nixpkgs.nixlore.dev>
References: <420067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420067/commits/18c8e8fc82997b2de32ffbab93ba8a08b534be0e
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporalite/package.nix | 37 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/te/temporalite/package.nix

diff --git a/pkgs/by-name/te/temporalite/package.nix b/pkgs/by-name/te/temporalite/package.nix
deleted file mode 100644
index eb9305942cc5..000000000000
--- a/pkgs/by-name/te/temporalite/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "temporalite";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "temporalio";
-    repo = "temporalite";
-    rev = "v${version}";
-    sha256 = "sha256-IEB9AFEt8U2zXYfbChfL/UH1rNSLPnfS396/cPE8UdE=";
-  };
-
-  vendorHash = "sha256-w86/XCMRGBmXM+oQ5+0qiX0fdwiKXvsmEkApuRLUOiA=";
-
-  subPackages = [ "cmd/temporalite" ];
-
-  postPatch = ''
-    substituteInPlace cmd/temporalite/ui_test.go \
-      --replace "TestNewUIConfigWithMissingConfigFile" "SkipNewUIConfigWithMissingConfigFile"
-
-    substituteInPlace cmd/temporalite/mtls_test.go \
-      --replace "TestMTLSConfig" "SkipMTLSConfig"
-  '';
-
-  meta = with lib; {
-    description = "Experimental distribution of Temporal that runs as a single process";
-    mainProgram = "temporalite";
-    homepage = "https://github.com/temporalio/temporalite";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lucperkins ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd8921c4472e..7b41ffbf4249 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1924,6 +1924,7 @@ mapAliases {
   teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
   teleport_14 = throw "teleport 14 has been removed as it is EOL. Please upgrade to Teleport 15 or later"; # Added 2024-10-18
   teleport_15 = throw "teleport 15 has been removed as it is EOL. Please upgrade to Teleport 16 or later"; # Added 2025-03-28
+  temporalite = throw "'temporalite' has been removed as it is obsolete and unmaintained, please use 'temporal-cli' instead (with `temporal server start-dev`)"; # Added 2025-06-26
   terminus-nerdfont = lib.warnOnInstantiate "terminus-nerdfont is redundant. Use nerd-fonts.terminess-ttf instead." nerd-fonts.terminess-ttf; # Added 2024-11-10
   temurin-bin-20 = throw "Temurin 20 has been removed as it has reached its end of life"; # Added 2024-08-01
   temurin-jre-bin-20 = throw "Temurin 20 has been removed as it has reached its end of life"; # Added 2024-08-01
