From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/42] quassel: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:56 +0000
Message-ID: <579597.patch.7d8b2dd44ba3@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/7d8b2dd44ba3161d17e96c704db8d1f9b3651337
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/qu/quassel/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qu/quassel/package.nix b/pkgs/by-name/qu/quassel/package.nix
index 7386d260aeed..bb3d646da6d3 100644
--- a/pkgs/by-name/qu/quassel/package.nix
+++ b/pkgs/by-name/qu/quassel/package.nix
@@ -95,6 +95,10 @@ stdenv.mkDerivation {
 
   dontWrapQtApps = true;
 
+  postInstall = lib.optionalString (stdenv.hostPlatform.isLinux && buildClient) ''
+    install -Dm644 ../data/quassel${lib.optionalString client "client"}.appdata.xml -t $out/share/metainfo
+  '';
+
   postFixup =
     lib.optionalString enableDaemon ''
       wrapProgram "$out/bin/quasselcore" --suffix PATH : "${qt6.qtbase}/bin"
