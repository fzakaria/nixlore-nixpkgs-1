From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/wyoming/piper: enable streaming audio
Date: Wed, 25 Jun 2025 01:16:51 +0000
Message-ID: <419745.patch.797f06120587@nixpkgs.nixlore.dev>
In-Reply-To: <419745@nixpkgs.nixlore.dev>
References: <419745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419745/commits/797f061205879ba8bfbef1e31d84881c086023c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With wyoming-piper 1.6.0 we can enable streaming audio on sentence
boundaries, which should improve the responsiveness.
---
 nixos/modules/services/home-automation/wyoming/piper.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index bf14d4ce85c6..e97f99b89ce1 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -96,6 +96,10 @@ in
                 apply = toString;
               };
 
+              streaming = mkEnableOption "audio streaming on sentence boundaries" // {
+                default = true;
+              };
+
               extraArgs = mkOption {
                 type = listOf str;
                 default = [ ];
@@ -158,6 +162,9 @@ in
                 "--noise-w"
                 options.noiseWidth
               ]
+              ++ lib.optionals options.streaming [
+                "--streaming"
+              ]
               ++ options.extraArgs
             );
             CapabilityBoundingSet = "";
