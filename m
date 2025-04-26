From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-piper: fix silently failing piper in systemd
Date: Sat, 26 Apr 2025 19:43:48 +0000
Message-ID: <402111.patch.61d4dd8da1f8@nixpkgs.nixlore.dev>
In-Reply-To: <402111@nixpkgs.nixlore.dev>
References: <402111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402111/commits/61d4dd8da1f8e01260eb54038f5329a262ef4e98
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, running piper would send say the libonnxruntime
could not be loaded. The stdout would be empty. Leading to wyoming-piper
to error with a FileNotFoundError for a file called ''
---
 nixos/modules/services/home-automation/wyoming/piper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index b4029eb631f2..bf14d4ce85c6 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -164,7 +164,7 @@ in
             DeviceAllow = "";
             DevicePolicy = "closed";
             LockPersonality = true;
-            MemoryDenyWriteExecute = true;
+            MemoryDenyWriteExecute = false; # required for onnxruntime
             PrivateDevices = true;
             PrivateUsers = true;
             ProtectHome = true;
