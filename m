From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alass: remove
Date: Sat, 25 Jan 2025 10:23:26 +0000
Message-ID: <376639.patch.7da0f6fb1130@nixpkgs.nixlore.dev>
In-Reply-To: <376639@nixpkgs.nixlore.dev>
References: <376639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376639/commits/7da0f6fb113045ab162099abd490a7c07feab3f3
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4 years since the last upstream commit.
---
 pkgs/by-name/al/alass/package.nix | 35 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/al/alass/package.nix

diff --git a/pkgs/by-name/al/alass/package.nix b/pkgs/by-name/al/alass/package.nix
deleted file mode 100644
index 0ae84ada3dfb..000000000000
--- a/pkgs/by-name/al/alass/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  makeWrapper,
-  ffmpeg,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "alass";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "kaegi";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-q1IV9TtmznpR7RO75iN0p16nmTja5ADWqFj58EOPWvU=";
-  };
-
-  cargoHash = "sha256-6swIoVp1B4CMvaGvq868LTKkzpI6zFKJNgUVqjdyH20=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram "$out/bin/alass-cli" --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}"
-  '';
-
-  meta = with lib; {
-    description = "Automatic Language-Agnostic Subtitles Synchronization";
-    homepage = "https://github.com/kaegi/alass";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ erictapen ];
-    mainProgram = "alass-cli";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..1b122f73e575 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -96,6 +96,7 @@ mapAliases {
   aeon = throw "aeon has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-07-15
   afl = throw "afl has been removed as the upstream project was archived. Consider using 'aflplusplus'"; # Added 2024-04-21
   agda-pkg = throw "agda-pkg has been removed due to being unmaintained"; # Added 2024-09-10"
+  alass = throw "'alass' has been removed due to being unmaintained upstream"; # Added 2025-01-25
   alsaLib = throw "'alsaLib' has been renamed to/replaced by 'alsa-lib'"; # Converted to throw 2024-10-17
   alsaOss = throw "'alsaOss' has been renamed to/replaced by 'alsa-oss'"; # Converted to throw 2024-10-17
   alsaPluginWrapper = throw "'alsaPluginWrapper' has been renamed to/replaced by 'alsa-plugins-wrapper'"; # Converted to throw 2024-10-17
