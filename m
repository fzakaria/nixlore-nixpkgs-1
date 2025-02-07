From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icingaweb2: include schema/ in $out/
Date: Fri, 07 Feb 2025 12:08:25 +0000
Message-ID: <380065.patch.f7c74c9b197d@nixpkgs.nixlore.dev>
In-Reply-To: <380065@nixpkgs.nixlore.dev>
References: <380065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380065/commits/f7c74c9b197d7d14ff1100bfc5ae96100cc3e927
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icinga Web's database migration hook expects it there.
---
 pkgs/servers/icingaweb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/icingaweb2/default.nix b/pkgs/servers/icingaweb2/default.nix
index ffa3325d52e2..5aa5e1bc9f32 100644
--- a/pkgs/servers/icingaweb2/default.nix
+++ b/pkgs/servers/icingaweb2/default.nix
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/share
-    cp -ra application bin etc library modules public $out
+    cp -ra application bin etc library modules public schema $out
     cp -ra doc $out/share
 
     wrapProgram $out/bin/icingacli --prefix PATH : "${lib.makeBinPath [ php83 ]}"
