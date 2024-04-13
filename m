From: "Charlie Moog" <cmoog@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-image: `fetch-ec2-metadata` should remain active after completion
Date: Sat, 13 Apr 2024 01:20:50 +0000
Message-ID: <303755.patch.6211b1917938@nixpkgs.nixlore.dev>
In-Reply-To: <303755@nixpkgs.nixlore.dev>
References: <303755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303755/commits/6211b191793836ee6e2eff335c79940fd84b78c1
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `RemainAfterExit = true` to allow downstream services
to specify `after = [ "fetch-ec2-metadata.service" ]` such that
they will await the readiness of the metadata server and
of the metadata directory on disk.
---
 nixos/modules/virtualisation/amazon-image.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 77730178422c..fccf5d124d84 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -75,8 +75,11 @@ in
       after = ["network-online.target"];
       path = [ pkgs.curl ];
       script = builtins.readFile ./ec2-metadata-fetcher.sh;
-      serviceConfig.Type = "oneshot";
-      serviceConfig.StandardOutput = "journal+console";
+      serviceConfig = {
+        Type = "oneshot";
+        StandardOutput = "journal+console";
+        RemainAfterExit = true;
+      };
     };
 
     # Amazon-issued AMIs include the SSM Agent by default, so we do the same.
