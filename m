From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cyme: add darwin support
Date: Mon, 23 Oct 2023 20:20:54 +0000
Message-ID: <263017.patch.a3ba0010c0b2@nixpkgs.nixlore.dev>
In-Reply-To: <263017@nixpkgs.nixlore.dev>
References: <263017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263017/commits/a3ba0010c0b244da076ec2c119987ea1e2835140
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyme/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
index bf2eabff76f3..3e32c22d2e41 100644
--- a/pkgs/by-name/cy/cyme/package.nix
+++ b/pkgs/by-name/cy/cyme/package.nix
@@ -3,6 +3,8 @@
 , fetchFromGitHub
 , rustPlatform
 , pkg-config
+, stdenv
+, darwin
 , libusb1
 , udev
 , nix-update-script
@@ -21,8 +23,22 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-hSd53K50Y4K/fYGfsT2fHUaipVSpeYN6/EOFlv4ocuE=";
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libusb1 udev ];
+  nativeBuildInputs = [
+    pkg-config
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.DarwinTools
+  ];
+
+  buildInputs = [
+    libusb1
+  ] ++ lib.optionals stdenv.isLinux [
+    udev
+  ];
+
+  checkFlags = lib.optionals stdenv.isDarwin [
+    # system_profiler is not available in the sandbox
+    "--skip=test_run"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
