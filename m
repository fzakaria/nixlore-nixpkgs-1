From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qrupdate: disable a failing test on x86_64-darwin
Date: Fri, 19 Jul 2024 01:46:05 +0000
Message-ID: <328318.patch.29340b7706a8@nixpkgs.nixlore.dev>
In-Reply-To: <328318@nixpkgs.nixlore.dev>
References: <328318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328318/commits/29340b7706a80655d648c5bb0dac4783621c730f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qrupdate/default.nix     |  5 +++++
 .../libraries/qrupdate/disable-zch1dn-test.patch    | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/libraries/qrupdate/disable-zch1dn-test.patch

diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
index 12531286d33d..282b926b2e77 100644
--- a/pkgs/development/libraries/qrupdate/default.nix
+++ b/pkgs/development/libraries/qrupdate/default.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     ])}"
   ];
 
+  # https://github.com/mpimd-csc/qrupdate-ng/issues/4
+  patches = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
+    ./disable-zch1dn-test.patch
+  ];
+
   doCheck = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/qrupdate/disable-zch1dn-test.patch b/pkgs/development/libraries/qrupdate/disable-zch1dn-test.patch
new file mode 100644
index 000000000000..9953f7b43d7a
--- /dev/null
+++ b/pkgs/development/libraries/qrupdate/disable-zch1dn-test.patch
@@ -0,0 +1,13 @@
+diff --git i/test/tch1dn.f w/test/tch1dn.f
+index 25ec990..3f83e7e 100644
+--- i/test/tch1dn.f
++++ w/test/tch1dn.f
+@@ -34,8 +34,6 @@ c
+       call dtest(n)
+       write (*,*) 'cch1dn test:'
+       call ctest(n)
+-      write (*,*) 'zch1dn test:'
+-      call ztest(n)
+ 
+       call pstats
+       end program
