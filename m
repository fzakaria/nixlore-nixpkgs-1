From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/autobrr: make use of package option
Date: Thu, 13 Feb 2025 13:47:37 +0000
Message-ID: <381759.patch.ce9137b32dc6@nixpkgs.nixlore.dev>
In-Reply-To: <381759@nixpkgs.nixlore.dev>
References: <381759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381759/commits/ce9137b32dc6bfa747ea78fdb683f0a12571574a
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package option was defined, but the generated systemd service was
hardcoded to use pkgs.autobrr.
---
 nixos/modules/services/misc/autobrr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
index 4694b8e80ed3..c898351c4316 100644
--- a/nixos/modules/services/misc/autobrr.nix
+++ b/nixos/modules/services/misc/autobrr.nix
@@ -76,7 +76,7 @@ in
         LoadCredential = "sessionSecret:${cfg.secretFile}";
         StateDirectory = "autobrr";
         ExecStartPre = "${lib.getExe pkgs.bash} -c '${templaterCmd}'";
-        ExecStart = "${lib.getExe pkgs.autobrr} --config %S/autobrr";
+        ExecStart = "${lib.getExe cfg.package} --config %S/autobrr";
         Restart = "on-failure";
       };
     };
