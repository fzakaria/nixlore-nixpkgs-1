From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] busybox: set `meta.mainProgram`
Date: Sun, 23 Mar 2025 17:03:07 +0000
Message-ID: <392448.patch.781bed21e4b5@nixpkgs.nixlore.dev>
In-Reply-To: <392448@nixpkgs.nixlore.dev>
References: <392448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392448/commits/781bed21e4b5be59b08b2573f1060b11d3a4a3da
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix this warning:
> evaluation warning: getExe: Package "busybox-1.36.1" does not have
> the meta.mainProgram attribute.
---
 pkgs/os-specific/linux/busybox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 4ce47eedba2a..90f92a51ef47 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -190,6 +190,7 @@ stdenv.mkDerivation rec {
     description = "Tiny versions of common UNIX utilities in a single small executable";
     homepage = "https://busybox.net/";
     license = licenses.gpl2Only;
+    mainProgram = "busybox";
     maintainers = with maintainers; [ TethysSvensson qyliss ];
     platforms = platforms.linux;
     priority = 15; # below systemd (halt, init, poweroff, reboot) and coreutils
