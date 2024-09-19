From: "matt1432" <matt@nelim.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/spotifyd: add warning when changing cache_path
Date: Thu, 19 Sep 2024 00:18:28 +0000
Message-ID: <342913.patch.4feb2cf33fff@nixpkgs.nixlore.dev>
In-Reply-To: <342913@nixpkgs.nixlore.dev>
References: <342913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342913/commits/4feb2cf33fff7073dd03c5fbfeada1d0e19f02fa
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/spotifyd.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
index 5518dc84c31b..acddc7f0530c 100644
--- a/nixos/modules/services/audio/spotifyd.nix
+++ b/nixos/modules/services/audio/spotifyd.nix
@@ -14,6 +14,7 @@ let
     mkIf
     mkOption
     mkPackageOption
+    optionals
     types
     ;
 
@@ -78,6 +79,10 @@ in
       }
     ];
 
+    warnings = optionals (cachePath != defaultCachePath) [
+      ''Changing the `cache_path` setting will not ensure that the service will have read/write permissions for that directory.''
+    ];
+
     systemd.services.spotifyd = {
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
