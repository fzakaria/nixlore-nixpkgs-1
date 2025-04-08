From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wireguard-go: 0.0.20230223 -> 0-unstable-2023-12-11; unbreak
Date: Tue, 08 Apr 2025 02:49:04 +0000
Message-ID: <396987.patch.899f54447412@nixpkgs.nixlore.dev>
In-Reply-To: <396987@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987/commits/899f54447412cecf59a85c7b4c7b44416baedaa3
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9e2f3860220280a5630971478b53c8ad9a991ca8 [0] fixed the compilation on
Go >1.22, but there are a bunch of fixes after the latest tag that
I think make sense to pull in at this point.

[0]: https://git.zx2c4.com/wireguard-go/commit/?id=9e2f3860220280a5630971478b53c8ad9a991ca8
---
 .../tools/networking/wireguard-go/default.nix | 97 ++++++++++---------
 1 file changed, 52 insertions(+), 45 deletions(-)

diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
index 8e4908c20a7f..fbc5ad5ee595 100644
--- a/pkgs/tools/networking/wireguard-go/default.nix
+++ b/pkgs/tools/networking/wireguard-go/default.nix
@@ -6,49 +6,56 @@
   wireguard-go,
 }:
 
-buildGoModule rec {
-  pname = "wireguard-go";
-  version = "0.0.20230223";
-
-  src = fetchzip {
-    url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${version}.tar.xz";
-    sha256 = "sha256-ZVWbZwSpxQvxwySS3cfzdRReFtHWk6LT2AuIe10hyz0=";
-  };
-
-  postPatch = ''
-    # Skip formatting tests
-    rm -f format_test.go
-  '';
-
-  vendorHash = "sha256-i6ncA71R0hi1SzqCLphhtF3yRAHDmOdYJQ6pf3UDBg8=";
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  postInstall = ''
-    mv $out/bin/wireguard $out/bin/wireguard-go
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = wireguard-go;
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    description = "Userspace Go implementation of WireGuard";
-    homepage = "https://git.zx2c4.com/wireguard-go/about/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      kirelagin
-      zx2c4
+buildGoModule (
+  finalAttrs:
+  let
+    rev = "12269c2761734b15625017d8565745096325392f";
+    shortVer = "${finalAttrs.version} (${lib.substring 0 7 rev})";
+  in
+  {
+    pname = "wireguard-go";
+    version = "0-unstable-2023-12-11";
+
+    src = fetchzip {
+      url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${rev}.tar.xz";
+      hash = "sha256-br7/dwr/e4HvBGJXh+6lWqxBUezt5iZNy9BFqEA1bLk=";
+    };
+
+    postPatch = ''
+      # Skip formatting tests
+      rm -f format_test.go
+
+      # Inject version
+      printf 'package main\n\nconst Version = "${shortVer}"' > version.go
+    '';
+
+    vendorHash = "sha256-RqZ/3+Xus5N1raiUTUpiKVBs/lrJQcSwr1dJib2ytwc=";
+
+    subPackages = [ "." ];
+
+    ldflags = [
+      "-s"
+      "-w"
     ];
-    mainProgram = "wireguard-go";
-    # Doesn't build with Go toolchain >1.22, build error:
-    # 'link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg'.
-    broken = true;
-  };
-}
+
+    postInstall = ''
+      mv $out/bin/wireguard $out/bin/wireguard-go
+    '';
+
+    passthru.tests.version = testers.testVersion {
+      package = wireguard-go;
+      version = "v${shortVer}";
+    };
+
+    meta = with lib; {
+      description = "Userspace Go implementation of WireGuard";
+      homepage = "https://git.zx2c4.com/wireguard-go/about/";
+      license = licenses.mit;
+      maintainers = with maintainers; [
+        kirelagin
+        zx2c4
+      ];
+      mainProgram = "wireguard-go";
+    };
+  }
+)
