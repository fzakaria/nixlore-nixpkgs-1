From: "kpcyrd" <git@rxv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] embedded-mono-img: init at 0.1.0
Date: Thu, 20 Mar 2025 00:48:32 +0000
Message-ID: <391420.patch.fa7ec426b317@nixpkgs.nixlore.dev>
In-Reply-To: <391420@nixpkgs.nixlore.dev>
References: <391420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391420/commits/fa7ec426b3172fdb0a0f8e3b8d5cac31339c0d4b
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/embedded-mono-img/package.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/em/embedded-mono-img/package.nix

diff --git a/pkgs/by-name/em/embedded-mono-img/package.nix b/pkgs/by-name/em/embedded-mono-img/package.nix
new file mode 100644
index 000000000000..3c8eb45065be
--- /dev/null
+++ b/pkgs/by-name/em/embedded-mono-img/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "embedded-mono-img";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = "embedded-mono-img";
+    tag = "v${version}";
+    hash = "sha256-eOW7DMNNmgJYcScfBwowxAJPSJbwAP55ZgqCAftH36U=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-6J2x+v52sL1UbggD3dDz7/kIKgfAjiCf4IvD9c6eGYs=";
+
+  meta = {
+    description = "Convert .png images to raw binary for embedded_graphics";
+    homepage = "https://github.com/kpcyrd/embedded-mono-img";
+    changelog = "https://github.com/kpcyrd/embedded-mono-img/releases/tag/v${version}";
+    mainProgram = "embedded-mono-img";
+    license = with lib.licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ kpcyrd ];
+    platforms = lib.platforms.all;
+  };
+}
