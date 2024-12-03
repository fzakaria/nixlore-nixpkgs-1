From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ps3-disc-dumper: add update script
Date: Tue, 03 Dec 2024 18:23:38 +0000
Message-ID: <361506.patch.540c7a13c20b@nixpkgs.nixlore.dev>
In-Reply-To: <361506@nixpkgs.nixlore.dev>
References: <361506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361506/commits/540c7a13c20bb94e0a7479d95890f4ae95413954
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3-disc-dumper/package.nix | 2 ++
 pkgs/by-name/ps/ps3-disc-dumper/update.sh   | 8 ++++++++
 2 files changed, 10 insertions(+)
 create mode 100755 pkgs/by-name/ps/ps3-disc-dumper/update.sh

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index 908481cbf677..4515d1cc9125 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -35,6 +35,8 @@ buildDotnetModule rec {
     openssl
   ];
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     homepage = "https://github.com/13xforever/ps3-disc-dumper";
     description = "Handy utility to make decrypted PS3 disc dumps";
diff --git a/pkgs/by-name/ps/ps3-disc-dumper/update.sh b/pkgs/by-name/ps/ps3-disc-dumper/update.sh
new file mode 100755
index 000000000000..0ea59c5145c8
--- /dev/null
+++ b/pkgs/by-name/ps/ps3-disc-dumper/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p bash nix nix-update git cacert
+set -eo pipefail
+
+prev_version=$(nix eval --raw -f. ps3-disc-dumper.version)
+nix-update ps3-disc-dumper
+[[ $(nix eval --raw -f. ps3-disc-dumper.version) == "$prev_version" ]] ||
+  $(nix-build . -A ps3-disc-dumper.fetch-deps --no-out-link)
