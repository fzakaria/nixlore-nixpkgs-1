From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] compressFirmwareXz: fail on broken symlinks
Date: Sun, 28 Jan 2024 11:26:54 +0000
Message-ID: <284493.patch.f279a2d4143a@nixpkgs.nixlore.dev>
In-Reply-To: <284493@nixpkgs.nixlore.dev>
References: <284493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284493/commits/f279a2d4143a12f0b1ff604a2144a62a48d8ebb9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would have caught the last two issues we had with compression.

(cherry picked from commit 24bb06069f1b979f3b516ac10c6d43cbac48db34)
---
 pkgs/build-support/kernel/compress-firmware-xz.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/kernel/compress-firmware-xz.nix b/pkgs/build-support/kernel/compress-firmware-xz.nix
index 437c89afe184..2c8e84fdae4d 100644
--- a/pkgs/build-support/kernel/compress-firmware-xz.nix
+++ b/pkgs/build-support/kernel/compress-firmware-xz.nix
@@ -21,4 +21,7 @@ runCommand "${firmware.name}-xz" args ''
         ln -vs -- "''${target/^${firmware}/$out}" "$out/$link"
       fi
   done
+
+  echo "Checking for broken symlinks:"
+  find -L $out -type l -print -execdir false -- '{}' '+'
 ''
