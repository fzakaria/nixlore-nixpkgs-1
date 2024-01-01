From: "Kevin Puetz" <puetzk@puetzk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepass-keeotp2: init at 1.5.9
Date: Mon, 01 Jan 2024 17:51:45 +0000
Message-ID: <278107.patch.319b97cb9fa3@nixpkgs.nixlore.dev>
In-Reply-To: <278107@nixpkgs.nixlore.dev>
References: <278107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278107/commits/319b97cb9fa3d74dd97818baeb292552108c34f7
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/keepass-plugins/keeotp2/default.nix  | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/keepass-plugins/keeotp2/default.nix

diff --git a/pkgs/applications/misc/keepass-plugins/keeotp2/default.nix b/pkgs/applications/misc/keepass-plugins/keeotp2/default.nix
new file mode 100644
index 000000000000..c8ad4efb2b0e
--- /dev/null
+++ b/pkgs/applications/misc/keepass-plugins/keeotp2/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, buildEnv, fetchurl, mono }:
+
+let
+  version = "1.5.9";
+  drv = stdenv.mkDerivation {
+    pname = "keeotp2";
+    inherit version;
+
+    src = fetchurl {
+      url    = "https://github.com/tiuub/KeeOtp2/releases/download/v${version}/KeeOtp2.plgx";
+      sha256 = "f5c797cea710e0cd170c47133d6144faa8d14b9c3d1e045da2d08c82682990c9";
+    };
+
+    meta = with lib; {
+      description = "KeeOtp2 is a plugin for KeePass. It provides a form to display one time passwords and is fully compatible with the built-in OTP function.";
+      homepage    = "https://github.com/tiuub/KeeOtp2";
+      platforms   = with lib.platforms; linux;
+      license     = licenses.mit;
+      maintainers = [ ];
+    };
+
+    dontUnpack = true;
+    installPhase = ''
+      mkdir -p $out/lib/dotnet/keepass/
+      cp $src $out/lib/dotnet/keepass/
+    '';
+  };
+in
+  # Mono is required to compile plugin at runtime, after loading.
+  buildEnv { name = drv.name; paths = [ mono drv ]; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4778d42ec69..cae1c4e8f3d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31486,6 +31486,8 @@ with pkgs;
 
   keepass-keeagent = callPackage ../applications/misc/keepass-plugins/keeagent { };
 
+  keepass-keeotp2 = callPackage ../applications/misc/keepass-plugins/keeotp2 { };
+
   keepass-keepasshttp = callPackage ../applications/misc/keepass-plugins/keepasshttp { };
 
   keepass-keepassrpc = callPackage ../applications/misc/keepass-plugins/keepassrpc { };
