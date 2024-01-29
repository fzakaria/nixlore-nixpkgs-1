From: "octodi" <127038896+octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update nixos/modules/programs/nist-feed.nix
Date: Mon, 29 Jan 2024 17:54:32 +0000
Message-ID: <284812.patch.978acd802700@nixpkgs.nixlore.dev>
In-Reply-To: <284812@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812/commits/978acd8027008a1529120a9b75b15eb9dcc5b4ab
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/programs/nist-feed.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
index ff315db88ccc..f1a3e68c3418 100644
--- a/nixos/modules/programs/nist-feed.nix
+++ b/nixos/modules/programs/nist-feed.nix
@@ -11,8 +11,8 @@ in
       enable = mkEnableOption (mdDoc "NIST Feed, which notifies you about the newest published CVEs");
       package = mkPackageOption pkgs "nist-feed" { };
       extraArgs = mkOption {
-        type = types.str;
-        default = "-l -s CRITICAL";
+        type = with types; listOf str;
+        default = [ "-l" "-s" "CRITICAL" ];
         description = mdDoc ''
           Arguments to provide to NIST-Feed, see a full list at
           <https://github.com/D3vil0p3r/NIST-Feed/blob/main/README.md#nist-feed>
