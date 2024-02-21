From: "Johnny Walker" <jwalker@designsforhealth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/ec2-metadata-fetcher: decompress gzip-compressed user data
Date: Wed, 21 Feb 2024 03:32:47 +0000
Message-ID: <290346.patch.80a4ce9ab841@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346/commits/80a4ce9ab841664bf10211a49b052b7a6def05a0
X-GitHub-Login: johnnywalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/290336
---
 nixos/modules/virtualisation/amazon-image.nix      |  7 ++++++-
 .../modules/virtualisation/ec2-metadata-fetcher.sh | 14 +++++++++++++-
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index 640c81cff474..5d582e130fc3 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -96,7 +96,12 @@ in
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
-      path = [ pkgs.curl ];
+      path = with pkgs; [
+        curl
+        file
+        gzip
+        mktemp
+      ];
       script = builtins.readFile ./ec2-metadata-fetcher.sh;
       serviceConfig.Type = "oneshot";
       serviceConfig.StandardOutput = "journal+console";
diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index 3035b0bdd8f2..a34b9c2d6f6e 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -61,7 +61,19 @@ get_imds() {
   curl --silent --show-error --fail --header "X-aws-ec2-metadata-token: $IMDS_TOKEN" "$@" || true
 }
 
+try_decompress() {
+  local temp
+  ftype=$(file --brief "$1")
+  case $ftype in
+    gzip*)
+      echo "decompressing: $1"
+      temp=$(mktemp)
+      zcat "$1" > "$temp"
+      mv "$temp" "$1"
+  esac
+}
+
 get_imds -o "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
-(umask 077 && get_imds -o "$metaDir/user-data" http://169.254.169.254/1.0/user-data)
+(umask 077 && get_imds -o "$metaDir/user-data" http://169.254.169.254/1.0/user-data && try_decompress "$metaDir/user-data")
 get_imds -o "$metaDir/hostname" http://169.254.169.254/1.0/meta-data/hostname
 get_imds -o "$metaDir/public-keys-0-openssh-key" http://169.254.169.254/1.0/meta-data/public-keys/0/openssh-key
