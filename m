From: "Jack Wilsdon" <jack.wilsdon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/klipper: fix serial value inheritance
Date: Fri, 03 May 2024 00:41:00 +0000
Message-ID: <308661.patch.464e353fcc34@nixpkgs.nixlore.dev>
In-Reply-To: <308661@nixpkgs.nixlore.dev>
References: <308661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308661/commits/464e353fcc340ff7ba1b967777fecb8a4222845c
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index f0972f8caff4..d9eef161eb72 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -113,6 +113,7 @@ in
               '';
               serial = lib.mkOption {
                 type = lib.types.nullOr path;
+                default = null;
                 description = "Path to serial port this printer is connected to. Leave `null` to derive it from `service.klipper.settings`.";
               };
               configFile = lib.mkOption {
