From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small: also gate on simpleUefiSystemdBoot test on x86_64
Date: Fri, 06 Sep 2024 08:27:40 +0000
Message-ID: <340025.patch.cc6e93a6178b@nixpkgs.nixlore.dev>
In-Reply-To: <340025@nixpkgs.nixlore.dev>
References: <340025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340025/commits/cc6e93a6178bee76311e20ef3621f2254028469e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're building it anyway, might as well
---
 nixos/release-small.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index ed205664a855..d3a70506ddec 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -103,7 +103,6 @@ in rec {
         "nixpkgs.tarball"
         "nixpkgs.release-checks"
       ]
-      (onSystems [ "aarch64-linux" ] "nixos.tests.installer.simpleUefiSystemdBoot")
       (map (onSystems [ "x86_64-linux" ]) [
         "nixos.tests.installer.lvm"
         "nixos.tests.installer.separateBoot"
@@ -117,6 +116,7 @@ in rec {
         "nixos.tests.containers-ip"
         "nixos.tests.firewall"
         "nixos.tests.ipv6"
+        "nixos.tests.installer.simpleUefiSystemdBoot"
         "nixos.tests.login"
         "nixos.tests.misc"
         "nixos.tests.nat.firewall"
