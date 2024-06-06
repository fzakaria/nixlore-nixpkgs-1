From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prosody: don't wrap prosodyctl
Date: Thu, 06 Jun 2024 23:44:24 +0000
Message-ID: <317860.patch.f2a6d8af8b36@nixpkgs.nixlore.dev>
In-Reply-To: <317860@nixpkgs.nixlore.dev>
References: <317860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317860/commits/f2a6d8af8b365e4823c5e251eb080e99ebb0c1cb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This overwrites the PROSODY_CONFIG and breaks other --config args

(cherry picked from commit 59530dbdbce1133173e8e1c18bec7b9572629dd2)
---
 pkgs/servers/xmpp/prosody/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 4f4e349fe09c..c9e606c5128b 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -75,8 +75,6 @@ stdenv.mkDerivation rec {
       ${concatMapStringsSep "\n" (module: ''
         cp -r $communityModules/mod_${module} $out/lib/prosody/modules/
       '') (lib.lists.unique(nixosModuleDeps ++ withCommunityModules ++ withOnlyInstalledCommunityModules))}
-      wrapProgram $out/bin/prosodyctl \
-        --add-flags '--config "/etc/prosody/prosody.cfg.lua"'
       make -C tools/migration install
     '';
 
