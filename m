From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vrcadvert: add update script
Date: Thu, 19 Dec 2024 15:19:38 +0000
Message-ID: <366571.patch.f874921b586e@nixpkgs.nixlore.dev>
In-Reply-To: <366571@nixpkgs.nixlore.dev>
References: <366571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366571/commits/f874921b586e115edbcb3557a085aa507651ed23
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58c0be8a93a9092e8314c10d754cd51ecd6cbedd)
---
 pkgs/by-name/vr/vrcadvert/package.nix | 2 ++
 pkgs/by-name/vr/vrcadvert/update.sh   | 8 ++++++++
 2 files changed, 10 insertions(+)
 create mode 100755 pkgs/by-name/vr/vrcadvert/update.sh

diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
index c331ad47f68f..3870aad0d857 100644
--- a/pkgs/by-name/vr/vrcadvert/package.nix
+++ b/pkgs/by-name/vr/vrcadvert/package.nix
@@ -29,6 +29,8 @@ buildDotnetModule rec {
   ];
   versionCheckProgram = "${placeholder "out"}/bin/VrcAdvert";
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Advertise your OSC app through OSCQuery";
     homepage = "https://github.com/galister/VrcAdvert";
diff --git a/pkgs/by-name/vr/vrcadvert/update.sh b/pkgs/by-name/vr/vrcadvert/update.sh
new file mode 100755
index 000000000000..874b5bb8e525
--- /dev/null
+++ b/pkgs/by-name/vr/vrcadvert/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p bash nix nix-update git cacert
+set -eo pipefail
+
+prev_version=$(nix eval --raw -f. vrcadvert.version)
+nix-update vrcadvert
+[[ $(nix eval --raw -f. vrcadvert.version) == "$prev_version" ]] ||
+  $(nix-build . -A vrcadvert.fetch-deps --no-out-link)
