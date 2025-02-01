From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: fix build on aarch64, take 2
Date: Sat, 01 Feb 2025 19:25:00 +0000
Message-ID: <378612.patch.a84157d90746@nixpkgs.nixlore.dev>
In-Reply-To: <378612@nixpkgs.nixlore.dev>
References: <378612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378612/commits/a84157d90746f2084ea2c2cddafb4e329f3773d1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #378593.
---
 pkgs/servers/monitoring/grafana/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index c356fe023b58..9b87d7540547 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -60,7 +60,8 @@ buildGoModule rec {
       cacert
       jq
       moreutils
-      python3
+      # required to run old node-gyp
+      (python3.withPackages (ps: [ ps.distutils ]))
       git
       # @esfx/equatable@npm:1.0.2 fails to build on darwin as it requires `xcbuild`
     ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcbuild ];
@@ -102,7 +103,8 @@ buildGoModule rec {
     jq
     moreutils
     removeReferencesTo
-    python3
+    # required to run old node-gyp
+    (python3.withPackages (ps: [ ps.distutils ]))
     faketty
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcbuild ];
 
