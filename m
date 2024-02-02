From: "Sebastian Gonzalez Oyuela" <sgonzalezoyuela@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] FIX : go agent jar file is inside ./lib folder, fixed the path
Date: Fri, 02 Feb 2024 17:29:39 +0000
Message-ID: <285846.patch.a9eba62d9e62@nixpkgs.nixlore.dev>
In-Reply-To: <285846@nixpkgs.nixlore.dev>
References: <285846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285846/commits/a9eba62d9e62cee71e69104a600023719e44eacc
X-GitHub-Login: sgonzalezoyuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue: https://github.com/NixOS/nixpkgs/issues/267544
---
 .../services/continuous-integration/gocd-agent/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/gocd-agent/default.nix b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
index c0d752443a16..56be46cb553d 100644
--- a/nixos/modules/services/continuous-integration/gocd-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
@@ -203,7 +203,7 @@ in {
         ${pkgs.git}/bin/git config --global --add http.sslCAinfo /etc/ssl/certs/ca-certificates.crt
         ${pkgs.jre}/bin/java ${concatStringsSep " " cfg.startupOptions} \
                         ${concatStringsSep " " cfg.extraOptions} \
-                              -jar ${pkgs.gocd-agent}/go-agent/agent-bootstrapper.jar \
+                              -jar ${pkgs.gocd-agent}/go-agent/lib/agent-bootstrapper.jar \
                               -serverUrl ${cfg.goServer}
       '';
 
