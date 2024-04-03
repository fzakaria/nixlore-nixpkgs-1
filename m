From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simple64-netplay-server: init at 2024.06.1
Date: Wed, 03 Apr 2024 16:30:33 +0000
Message-ID: <301287.patch.80aa9b2146c1@nixpkgs.nixlore.dev>
In-Reply-To: <301287@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287/commits/80aa9b2146c128cd8e3c4fc975f1c19cd53e131c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/simple64-netplay-server/package.nix    | 27 +++++++++++++++++++
 pkgs/by-name/si/simple64/package.nix          |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/si/simple64-netplay-server/package.nix

diff --git a/pkgs/by-name/si/simple64-netplay-server/package.nix b/pkgs/by-name/si/simple64-netplay-server/package.nix
new file mode 100644
index 000000000000..9f39a3b782d3
--- /dev/null
+++ b/pkgs/by-name/si/simple64-netplay-server/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "simple64-netplay-server";
+  version = "2024.06.1";
+
+  src = fetchFromGitHub {
+    owner = "simple64";
+    repo = "simple64-netplay-server";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-WTEtTzRkXuIusfK6Nbj1aLwXcXyaXQi+j3SsDrvtLKo=";
+  };
+
+  vendorHash = "sha256-zfLSti368rBHj17HKDZKtOQQrhVGVa2CaieaDGHcZOk=";
+
+  meta = {
+    description = "Dedicated server for simple64 netplay";
+    homepage = "https://github.com/simple64/simple64-netplay-server";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "simple64-netplay-server";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/by-name/si/simple64/package.nix b/pkgs/by-name/si/simple64/package.nix
index b55c75414161..4c00f6b806dd 100644
--- a/pkgs/by-name/si/simple64/package.nix
+++ b/pkgs/by-name/si/simple64/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     hidapi
     qt6.qtbase
     qt6.qtwebsockets
+    qt6.qtwayland
   ];
 
   dontUseCmakeConfigure = true;
