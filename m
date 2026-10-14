From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/41] ivyterm: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:30 +0000
Message-ID: <574150.patch.74ada0d8f0a4@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/74ada0d8f0a40585aada8e9061f74c8355940189
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/iv/ivyterm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/iv/ivyterm/package.nix b/pkgs/by-name/iv/ivyterm/package.nix
index 4133fd7c760a..91c052a82e06 100644
--- a/pkgs/by-name/iv/ivyterm/package.nix
+++ b/pkgs/by-name/iv/ivyterm/package.nix
@@ -37,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     install -D data/com.tomiyou.ivyTerm.desktop -t $out/share/applications
     install -D data/com.tomiyou.ivyTerm.svg -t $out/share/icons
+    install -Dm644 data/com.tomiyou.ivyTerm.metainfo.xml -t $out/share/metainfo
   '';
 
   passthru = {
