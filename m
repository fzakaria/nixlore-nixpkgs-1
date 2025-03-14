From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/apparmor: fix test baseline
Date: Fri, 14 Mar 2025 16:34:17 +0000
Message-ID: <389866.patch.8cc442c085bf@nixpkgs.nixlore.dev>
In-Reply-To: <389866@nixpkgs.nixlore.dev>
References: <389866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389866/commits/8cc442c085bf16149c445e40adde501e113cb6d8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/apparmor/makeExpectedPolicies.nix | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/apparmor/makeExpectedPolicies.nix b/nixos/tests/apparmor/makeExpectedPolicies.nix
index 0d9238b68530..f8cf7a82860e 100644
--- a/nixos/tests/apparmor/makeExpectedPolicies.nix
+++ b/nixos/tests/apparmor/makeExpectedPolicies.nix
@@ -1,14 +1,14 @@
 { pkgs }:
 ''
-  ixr ${pkgs.bash}/libexec/**,
-  mr ${pkgs.bash}/lib/**.so*,
-  mr ${pkgs.bash}/lib64/**.so*,
-  mr ${pkgs.bash}/share/**,
-  r ${pkgs.bash},
-  r ${pkgs.bash}/etc/**,
-  r ${pkgs.bash}/lib/**,
-  r ${pkgs.bash}/lib64/**,
-  x ${pkgs.bash}/foo/**,
+  ixr ${pkgs.bashNonInteractive}/libexec/**,
+  mr ${pkgs.bashNonInteractive}/lib/**.so*,
+  mr ${pkgs.bashNonInteractive}/lib64/**.so*,
+  mr ${pkgs.bashNonInteractive}/share/**,
+  r ${pkgs.bashNonInteractive},
+  r ${pkgs.bashNonInteractive}/etc/**,
+  r ${pkgs.bashNonInteractive}/lib/**,
+  r ${pkgs.bashNonInteractive}/lib64/**,
+  x ${pkgs.bashNonInteractive}/foo/**,
   ixr ${pkgs.glibc}/libexec/**,
   mr ${pkgs.glibc}/lib/**.so*,
   mr ${pkgs.glibc}/lib64/**.so*,
@@ -54,6 +54,15 @@
   r ${pkgs.libunistring}/lib/**,
   r ${pkgs.libunistring}/lib64/**,
   x ${pkgs.libunistring}/foo/**,
+  ixr ${pkgs.tzdata}/libexec/**,
+  mr ${pkgs.tzdata}/lib/**.so*,
+  mr ${pkgs.tzdata}/lib64/**.so*,
+  mr ${pkgs.tzdata}/share/**,
+  r ${pkgs.tzdata},
+  r ${pkgs.tzdata}/etc/**,
+  r ${pkgs.tzdata}/lib/**,
+  r ${pkgs.tzdata}/lib64/**,
+  x ${pkgs.tzdata}/foo/**,
   ixr ${pkgs.glibc.libgcc}/libexec/**,
   mr ${pkgs.glibc.libgcc}/lib/**.so*,
   mr ${pkgs.glibc.libgcc}/lib64/**.so*,
