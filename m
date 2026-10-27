From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/42] rclone-browser: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:57 +0000
Message-ID: <579597.patch.5976c204a066@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/5976c204a0662d18a55e192e3607c8f919d8a8ba
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/rc/rclone-browser/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rc/rclone-browser/package.nix b/pkgs/by-name/rc/rclone-browser/package.nix
index 17c8cce1173f..7e3fa035f65a 100644
--- a/pkgs/by-name/rc/rclone-browser/package.nix
+++ b/pkgs/by-name/rc/rclone-browser/package.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ qt5.qtbase ];
 
+  postInstall = ''
+    install -Dm644 ../assets/rclone-browser.appdata.xml $out/share/metainfo/org.kapitainsky.rclone_browser.metainfo.xml
+  '';
+
   meta = {
     changelog = "https://github.com/kapitainsky/RcloneBrowser/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     homepage = "https://github.com/kapitainsky/RcloneBrowser";
