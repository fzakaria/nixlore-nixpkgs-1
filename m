From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/nginx-sso: use 'lib.getExe'
Date: Tue, 09 Jul 2024 13:18:18 +0000
Message-ID: <325838.patch.cf2b6c4eb271@nixpkgs.nixlore.dev>
In-Reply-To: <325838@nixpkgs.nixlore.dev>
References: <325838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325838/commits/cf2b6c4eb271c7e3b42696bc03956b3a184a422c
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/nginx-sso.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/nginx-sso.nix b/nixos/modules/services/security/nginx-sso.nix
index c8d11c02d071..10341b32ccf7 100644
--- a/nixos/modules/services/security/nginx-sso.nix
+++ b/nixos/modules/services/security/nginx-sso.nix
@@ -4,7 +4,6 @@ with lib;
 
 let
   cfg = config.services.nginx.sso;
-  pkg = getBin cfg.package;
   format = pkgs.formats.yaml { };
   configYml = format.generate "nginx-sso.yml" cfg.configuration;
 in {
@@ -49,9 +48,9 @@ in {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         ExecStart = ''
-          ${pkg}/bin/nginx-sso \
+          ${lib.getExe cfg.package} \
             --config ${configYml} \
-            --frontend-dir ${pkg}/share/frontend
+            --frontend-dir ${lib.getBin cfg.package}/share/frontend
         '';
         Restart = "always";
         DynamicUser = true;
