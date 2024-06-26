From: "Evyatar Stalinsky" <evyatar@stalinsky.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Fix missing lib inheritance
Date: Wed, 26 Jun 2024 22:44:56 +0000
Message-ID: <322766.patch.125d8943abf7@nixpkgs.nixlore.dev>
In-Reply-To: <322766@nixpkgs.nixlore.dev>
References: <322766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322766/commits/125d8943abf7268c34fefee7080db03124930fb5
X-GitHub-Login: evyatark2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index a5e5a0445f7a..998d42241e28 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -1,4 +1,7 @@
 { config, lib, pkgs, ... }:
+
+with lib;
+
 let
 
   name = "mpd";
