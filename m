From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linuxMinimal: use fetchurlBoot
Date: Thu, 03 Jul 2025 08:48:03 +0000
Message-ID: <422014.patch.c897b562e13b@nixpkgs.nixlore.dev>
In-Reply-To: <422014@nixpkgs.nixlore.dev>
References: <422014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422014/commits/c897b562e13be7ac666d2b5fbcbe7dc8a57a7ad9
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency chain goes something like:

util-linuxMinimal -> fetchurl -> nss-cacert -> \
python3.13-buildcatrust -> python3 which causes infinite recursion if
a hash is left out. So override fetchurl to fetchurlBoot just for the
minimal util-linux.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a74cd2dd5122..6bf1e4fe7e79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11394,6 +11394,7 @@ with pkgs;
   usbrelayd = callPackage ../os-specific/linux/usbrelay/daemon.nix { };
 
   util-linuxMinimal = util-linux.override {
+    fetchurl = stdenv.fetchurlBoot;
     cryptsetupSupport = false;
     nlsSupport = false;
     ncursesSupport = false;
