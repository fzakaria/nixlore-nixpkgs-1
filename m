From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireproxy: 1.0.8 -> 1.0.9
Date: Fri, 19 Apr 2024 15:06:16 +0000
Message-ID: <305327.patch.653bc008b368@nixpkgs.nixlore.dev>
In-Reply-To: <305327@nixpkgs.nixlore.dev>
References: <305327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305327/commits/653bc008b3683ee97a8c1eab4ce9a7b0f96f4f47
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireproxy/package.nix       | 40 +++++++++++++++++++++
 pkgs/tools/networking/wireproxy/default.nix | 40 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/wi/wireproxy/package.nix
 delete mode 100644 pkgs/tools/networking/wireproxy/default.nix

diff --git a/pkgs/by-name/wi/wireproxy/package.nix b/pkgs/by-name/wi/wireproxy/package.nix
new file mode 100644
index 000000000000..b244364c8c9b
--- /dev/null
+++ b/pkgs/by-name/wi/wireproxy/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, testers
+, wireproxy
+}:
+
+buildGoModule rec {
+  pname = "wireproxy";
+  version = "1.0.9";
+
+  src = fetchFromGitHub {
+    owner = "pufferffish";
+    repo = "wireproxy";
+    rev = "v${version}";
+    hash = "sha256-VPIEgvUg0h80Cd611zXQ5mhamfJTQpaDK9kiUMy2G0A=";
+  };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  vendorHash = "sha256-DNTPzZSxcjkcv7RygTpOIgdYEQ8wBPkuJqfzZGt8ExI=";
+
+  passthru.tests.version = testers.testVersion {
+    package = wireproxy;
+    command = "wireproxy --version";
+    version = src.rev;
+  };
+
+  meta = with lib; {
+    description = "Wireguard client that exposes itself as a socks5 proxy";
+    homepage = "https://github.com/pufferffish/wireproxy";
+    license = licenses.isc;
+    maintainers = with maintainers; [ _3JlOy-PYCCKUi ];
+    mainProgram = "wireproxy";
+  };
+}
diff --git a/pkgs/tools/networking/wireproxy/default.nix b/pkgs/tools/networking/wireproxy/default.nix
deleted file mode 100644
index 1c5eda9f1cd4..000000000000
--- a/pkgs/tools/networking/wireproxy/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, testers
-, wireproxy
-}:
-
-buildGoModule rec {
-  pname = "wireproxy";
-  version = "1.0.8";
-
-  src = fetchFromGitHub {
-    owner = "pufferffish";
-    repo = "wireproxy";
-    rev = "v${version}";
-    hash = "sha256-2gio+kyjIvaNjb/+M8M5YvbAPbQX+B9A/Qly2kyFZXw=";
-  };
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=v${version}"
-  ];
-
-  vendorHash = "sha256-u5/ppH+8mcR3AdPnA6vDFL4GwVzbUj679I4zBw80HU0=";
-
-  passthru.tests.version = testers.testVersion {
-    package = wireproxy;
-    command = "wireproxy --version";
-    version = src.rev;
-  };
-
-  meta = with lib; {
-    description = "Wireguard client that exposes itself as a socks5 proxy";
-    homepage = "https://github.com/octeep/wireproxy";
-    license = licenses.isc;
-    maintainers = with maintainers; [ _3JlOy-PYCCKUi ];
-    mainProgram = "wireproxy";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb74ff63aa15..dcb5058ab420 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14407,8 +14407,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  wireproxy = callPackage ../tools/networking/wireproxy { };
-
   wiringpi = callPackage ../os-specific/linux/wiringpi { };
 
   wg-friendly-peer-names = callPackage ../tools/networking/wg-friendly-peer-names { };
