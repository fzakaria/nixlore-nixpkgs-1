From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/42] dhewm3: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:31 +0000
Message-ID: <579597.patch.2f60bdb81df6@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/2f60bdb81df67cfbfdcd03b98caf12d1b528712e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091931.033KUjasMc8MS1J82n7LTyhzNqErvh0IMtEnB2nIS2c@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/dh/dhewm3/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dh/dhewm3/package.nix b/pkgs/by-name/dh/dhewm3/package.nix
index 78d1f3ff8a0c..7ef156965b61 100644
--- a/pkgs/by-name/dh/dhewm3/package.nix
+++ b/pkgs/by-name/dh/dhewm3/package.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     curl
   ];
 
+  postInstall = ''
+    install -Dm644 $src/dist/linux/share/metainfo/org.dhewm3.Dhewm3.metainfo.xml -t $out/share/metainfo
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "dhewm3";
