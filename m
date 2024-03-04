From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kminion: add meta.updateScript
Date: Mon, 04 Mar 2024 08:15:55 +0000
Message-ID: <293189.patch.6766d4335e01@nixpkgs.nixlore.dev>
In-Reply-To: <293189@nixpkgs.nixlore.dev>
References: <293189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293189/commits/6766d4335e01148cd994256c644442d1daab91ad
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/km/kminion/package.nix | 2 ++
 pkgs/by-name/km/kminion/update.sh   | 4 ++++
 2 files changed, 6 insertions(+)
 create mode 100644 pkgs/by-name/km/kminion/update.sh

diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
index 2d8c16b3cac9..d42092a7234d 100644
--- a/pkgs/by-name/km/kminion/package.nix
+++ b/pkgs/by-name/km/kminion/package.nix
@@ -19,6 +19,8 @@ buildGoModule rec {
 
   doCheck = false;
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "KMinion is a feature-rich Prometheus exporter for Apache Kafka written in Go";
     license = licenses.mit;
diff --git a/pkgs/by-name/km/kminion/update.sh b/pkgs/by-name/km/kminion/update.sh
new file mode 100644
index 000000000000..a19179340a5f
--- /dev/null
+++ b/pkgs/by-name/km/kminion/update.sh
@@ -0,0 +1,4 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update common-updater-scripts
+
+nix-update kminion
