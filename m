From: =?utf-8?q?James_=E2=80=98Twey=E2=80=99_Kay?= <twey@twey.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ouroboros: init at 0.20.1
Date: Sun, 12 Nov 2023 17:17:23 +0000
Message-ID: <267080.patch.019147176d59@nixpkgs.nixlore.dev>
In-Reply-To: <267080@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080/commits/019147176d59fe31905f938852c2dfca37ae8176
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ouroboros/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/networking/ouroboros/default.nix

diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
new file mode 100644
index 000000000000..9ca48c1d8fd5
--- /dev/null
+++ b/pkgs/applications/networking/ouroboros/default.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, lib
+, cmake
+, dnsutils
+, fetchgit
+, fuse
+, libgcrypt
+, openssl
+, pkg-config
+, protobuf
+, protobufc
+, systemd
+}:
+stdenv.mkDerivation rec {
+  pname = "ouroboros";
+  version = "0.20.1";
+  src = fetchgit {
+    url = "git://ouroboros.rocks/${pname}";
+    rev = version;
+    hash = "sha256-r5IyWEdNDfrJnW8Th+pWvGVFHsxEp91IQomesLNADJI=";
+  };
+  buildInputs = [
+    cmake
+    dnsutils
+    fuse
+    libgcrypt
+    openssl
+    pkg-config
+    protobuf
+    protobufc
+    systemd
+  ];
+  cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];
+  meta = {
+    description = "A future network prototype descended from RINA";
+    homepage = "https://ouroboros.rocks/";
+    license = with lib.licenses; [
+      lgpl21 # library
+      gpl2 # daemons
+      bsd3 # tools
+    ];
+    maintainers = with lib.maintainers; [ twey ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6db14e7aa9cb..a8d2a2989665 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5665,6 +5665,8 @@ with pkgs;
 
   otf2bdf = callPackage ../applications/misc/otf2bdf { };
 
+  ouroboros = callPackage ../applications/networking/ouroboros { };
+
   pastel = callPackage ../applications/misc/pastel {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
