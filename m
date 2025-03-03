From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fix: use getExe instead of harcoding binary
Date: Mon, 03 Mar 2025 23:53:59 +0000
Message-ID: <386878.patch.279676cd4ab8@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878/commits/279676cd4ab8209aeca61808cfce8302b73d120a
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/openbao.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
index 0e8769bf3b9f..af339f1d8628 100644
--- a/nixos/modules/services/security/openbao.nix
+++ b/nixos/modules/services/security/openbao.nix
@@ -244,7 +244,7 @@ in
       serviceConfig = {
         User = "openbao";
         Group = "openbao";
-        ExecStart = "${cfg.package}/bin/bao server ${configOptions}";
+        ExecStart = "${lib.getExe cfg.package} server ${configOptions}";
         ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
         StateDirectory = "openbao";
         # In `dev` mode openbao will put its token here
