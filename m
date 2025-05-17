From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: fix Joplin Backup plugin failing to creating archive
Date: Sat, 17 May 2025 06:01:03 +0000
Message-ID: <407820.patch.e081076523f0@nixpkgs.nixlore.dev>
In-Reply-To: <407820@nixpkgs.nixlore.dev>
References: <407820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407820/commits/e081076523f05dc6269c3cb519125169fa7398d2
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index cb314eaf4c93..b7481d859cb0 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -88,6 +88,10 @@ let
 
     sourceRoot = if stdenv.hostPlatform.isx86_64 then "Joplin ${version}" else ".";
 
+    postPatch = ''
+      chmod a+x Joplin.app/Contents/Resources/build/7zip/7za
+    '';
+
     installPhase = ''
       runHook preInstall
       mkdir -p $out/Applications
