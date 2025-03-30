From: "fredrikr79" <fredrikrobertsen7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/coturn: switch systemd service type to notify
Date: Sun, 30 Mar 2025 16:54:57 +0000
Message-ID: <394670.patch.1a1b23399858@nixpkgs.nixlore.dev>
In-Reply-To: <394670@nixpkgs.nixlore.dev>
References: <394670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394670/commits/1a1b23399858b40bb09e377c380037bae6a56dca
X-GitHub-Login: fredrikr79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/coturn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
index 2c89c3a12fb5..95372945d91f 100644
--- a/nixos/modules/services/networking/coturn.nix
+++ b/nixos/modules/services/networking/coturn.nix
@@ -363,7 +363,7 @@ in
               chmod 640 ${runConfig}
             '';
             serviceConfig = rec {
-              Type = "simple";
+              Type = "notify";
               ExecStart = utils.escapeSystemdExecArgs [
                 (lib.getExe' pkgs.coturn "turnserver")
                 "-c"
