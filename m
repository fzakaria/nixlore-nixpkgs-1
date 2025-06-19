From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/autossh: remove unnecessary check for null monitoringPort
Date: Thu, 19 Jun 2025 18:36:16 +0000
Message-ID: <418228.patch.02ae852ef36d@nixpkgs.nixlore.dev>
In-Reply-To: <418228@nixpkgs.nixlore.dev>
References: <418228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418228/commits/02ae852ef36dcd61438423f12948c2650a7a5b59
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

monitoringPort already defaults to 0
---
 nixos/modules/services/networking/autossh.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/autossh.nix b/nixos/modules/services/networking/autossh.nix
index d40c7b5cb415..683134f0b023 100644
--- a/nixos/modules/services/networking/autossh.nix
+++ b/nixos/modules/services/networking/autossh.nix
@@ -88,9 +88,6 @@ in
         acc
         // {
           "autossh-${s.name}" =
-            let
-              mport = if s ? monitoringPort then s.monitoringPort else 0;
-            in
             {
               description = "AutoSSH session (" + s.name + ")";
 
@@ -108,7 +105,7 @@ in
                 # AutoSSH may exit with 0 code if the SSH session was
                 # gracefully terminated by either local or remote side.
                 Restart = "on-success";
-                ExecStart = "${pkgs.autossh}/bin/autossh -M ${toString mport} ${s.extraArguments}";
+                ExecStart = "${pkgs.autossh}/bin/autossh -M ${toString s.monitoringPort} ${s.extraArguments}";
               };
             };
         }
