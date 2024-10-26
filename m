From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] avalanchego: move to by-name
Date: Sat, 26 Oct 2024 13:35:21 +0000
Message-ID: <351441.patch.de9822cc8aa9@nixpkgs.nixlore.dev>
In-Reply-To: <351441@nixpkgs.nixlore.dev>
References: <351441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351441/commits/de9822cc8aa95758bcacb98462a1bb40fb263f62
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/avalanchego/default.nix        | 45 -------------------
 pkgs/by-name/av/avalanchego/package.nix       | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 45 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/networking/avalanchego/default.nix
 create mode 100644 pkgs/by-name/av/avalanchego/package.nix

diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
deleted file mode 100644
index 97bf552604d4..000000000000
--- a/pkgs/applications/networking/avalanchego/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ IOKit
-, buildGoModule
-, fetchFromGitHub
-, lib
-, stdenv
-}:
-
-buildGoModule rec {
-  pname = "avalanchego";
-  version = "1.11.11";
-
-  src = fetchFromGitHub {
-    owner = "ava-labs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-9NhwxB5AeGvQgZbjNu5WWHiP194ws7s1WDtCntLr//g=";
-  };
-
-  vendorHash = "sha256-A8Bf/KzTFvC/hFLU1k6M89649wjoqnIXRQ1uJaTj9YA=";
-  # go mod vendor has a bug, see: https://github.com/golang/go/issues/57529
-  proxyVendor = true;
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ];
-
-  subPackages = [ "main" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/ava-labs/avalanchego/version.GitCommit=${version}"
-  ];
-
-  postInstall = ''
-    mv $out/bin/{main,${pname}}
-  '';
-
-  meta = with lib; {
-    description = "Go implementation of an Avalanche node";
-    homepage = "https://github.com/ava-labs/avalanchego";
-    changelog = "https://github.com/ava-labs/avalanchego/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ urandom qjoly ];
-    mainProgram = "avalanchego";
-  };
-}
diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
new file mode 100644
index 000000000000..97bf552604d4
--- /dev/null
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -0,0 +1,45 @@
+{ IOKit
+, buildGoModule
+, fetchFromGitHub
+, lib
+, stdenv
+}:
+
+buildGoModule rec {
+  pname = "avalanchego";
+  version = "1.11.11";
+
+  src = fetchFromGitHub {
+    owner = "ava-labs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-9NhwxB5AeGvQgZbjNu5WWHiP194ws7s1WDtCntLr//g=";
+  };
+
+  vendorHash = "sha256-A8Bf/KzTFvC/hFLU1k6M89649wjoqnIXRQ1uJaTj9YA=";
+  # go mod vendor has a bug, see: https://github.com/golang/go/issues/57529
+  proxyVendor = true;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ IOKit ];
+
+  subPackages = [ "main" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ava-labs/avalanchego/version.GitCommit=${version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/{main,${pname}}
+  '';
+
+  meta = with lib; {
+    description = "Go implementation of an Avalanche node";
+    homepage = "https://github.com/ava-labs/avalanchego";
+    changelog = "https://github.com/ava-labs/avalanchego/releases/tag/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ urandom qjoly ];
+    mainProgram = "avalanchego";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ff8d0027675..16b91255fa60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27898,10 +27898,6 @@ with pkgs;
 
   av-98 = callPackage ../applications/networking/browsers/av-98 { };
 
-  avalanchego = callPackage ../applications/networking/avalanchego {
-    inherit (darwin.apple_sdk.frameworks) IOKit;
-  };
-
   avizo = callPackage ../applications/misc/avizo { };
 
   avocode = callPackage ../applications/graphics/avocode { };
