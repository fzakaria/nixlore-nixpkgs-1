From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/clatd: remove invalid startLimitIntervalSec
Date: Thu, 02 May 2024 21:18:19 +0000
Message-ID: <308622.patch.09073330e0d3@nixpkgs.nixlore.dev>
In-Reply-To: <308622@nixpkgs.nixlore.dev>
References: <308622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308622/commits/09073330e0d33c5dcda2f1717a2235e068b235b2
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `startLimitIntervalSec` option is not valid under `serviceConfig`.
---
 nixos/modules/services/networking/clatd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/clatd.nix b/nixos/modules/services/networking/clatd.nix
index 76e0c130ca46..de6cde4e979c 100644
--- a/nixos/modules/services/networking/clatd.nix
+++ b/nixos/modules/services/networking/clatd.nix
@@ -43,7 +43,6 @@ in
 
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/clatd -c ${configFile}";
-        startLimitIntervalSec = 0;
 
         # Hardening
         CapabilityBoundingSet = [
