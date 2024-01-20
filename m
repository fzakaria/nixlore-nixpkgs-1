From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] cc-wrapper: add local binding for libcxx
Date: Sat, 20 Jan 2024 04:51:42 +0000
Message-ID: <282221.patch.cfaec1617205@nixpkgs.nixlore.dev>
In-Reply-To: <282221@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221/commits/cfaec1617205a8bf8960141921ccf89c0dd80630
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the previous commit eliminated all uses of `libcxx` within
`cc-wrapper/default.nix` (except for the binding of `libcxx_args`),
this commit -- which adds a new binding for `libcxx` -- should have
absolutely no effect.
---
 pkgs/build-support/cc-wrapper/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 1ea2fc0da48e..bd5482b2b7ec 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -112,6 +112,13 @@ let
   gccForLibs_solib = getLib gccForLibs
     + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
+  libcxx =
+    if libcxx_args != null
+    then libcxx_args
+    else if useGccForLibs
+    then getLib gccForLibs
+    else null;
+
   # Analogously to cc_solib and gccForLibs_solib
   libcxx_solib = "${lib.getLib libcxx_args}/lib";
 
