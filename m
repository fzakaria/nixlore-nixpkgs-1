From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monitoring-plugins: use /run/wrappers/bin/mailq for mailq
Date: Sun, 25 May 2025 16:57:50 +0000
Message-ID: <410854.patch.fc2cd2ba6f62@nixpkgs.nixlore.dev>
In-Reply-To: <410854@nixpkgs.nixlore.dev>
References: <410854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410854/commits/fc2cd2ba6f62163b12ffe26c706a759734c3ca9d
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of /run/wrappers/sendmail

Since 25.05 sendmail has started just hanging on my postfix instance
(simple nixos mailserver)
---
 pkgs/by-name/mo/monitoring-plugins/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/mo/monitoring-plugins/package.nix b/pkgs/by-name/mo/monitoring-plugins/package.nix
index 95abd51614f7..4454909310d4 100644
--- a/pkgs/by-name/mo/monitoring-plugins/package.nix
+++ b/pkgs/by-name/mo/monitoring-plugins/package.nix
@@ -35,11 +35,6 @@ let
     net-snmp
     procps
   ];
-
-  mailq = runCommand "mailq-wrapper" { preferLocalBuild = true; } ''
-    mkdir -p $out/bin
-    ln -s /run/wrappers/bin/sendmail $out/bin/mailq
-  '';
 in
 stdenv.mkDerivation rec {
   pname = "monitoring-plugins";
@@ -72,7 +67,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--libexecdir=${placeholder "out"}/bin"
-    "--with-mailq-command=${mailq}/bin/mailq"
+    "--with-mailq-command=/run/wrappers/bin/mailq"
     "--with-sudo-command=/run/wrappers/bin/sudo"
   ];
 
