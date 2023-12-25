From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/languagetool: add restart on failure
Date: Mon, 25 Dec 2023 11:46:24 +0000
Message-ID: <276692.patch.571ec7031a14@nixpkgs.nixlore.dev>
In-Reply-To: <276692@nixpkgs.nixlore.dev>
References: <276692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276692/commits/571ec7031a149acf105c5b395620e3806bc8e609
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restart languageserver systemd service on fail
---
 nixos/modules/services/misc/languagetool.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
index 2db882ecb8bf..2a7e68c9053a 100644
--- a/nixos/modules/services/misc/languagetool.nix
+++ b/nixos/modules/services/misc/languagetool.nix
@@ -82,6 +82,7 @@ in
         RestrictNamespaces = [ "" ];
         SystemCallFilter = [ "@system-service" "~ @privileged" ];
         ProtectHome = "yes";
+        Restart = "on-failure";
         ExecStart = ''
           ${cfg.jrePackage}/bin/java \
             -cp ${cfg.package}/share/languagetool-server.jar \
