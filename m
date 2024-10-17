From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkarr: init at v2.0.0
Date: Thu, 17 Oct 2024 18:22:54 +0000
Message-ID: <349338.patch.9c4158a9b3e1@nixpkgs.nixlore.dev>
In-Reply-To: <349338@nixpkgs.nixlore.dev>
References: <349338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349338/commits/9c4158a9b3e1cef2c7409501b9d4c0f609c72212
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkarr/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkarr/package.nix

diff --git a/pkgs/by-name/pk/pkarr/package.nix b/pkgs/by-name/pk/pkarr/package.nix
new file mode 100644
index 000000000000..afdc01723f22
--- /dev/null
+++ b/pkgs/by-name/pk/pkarr/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  darwin,
+  rustPlatform,
+  stdenv,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "pkarr";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "pubky";
+    repo = "pkarr";
+    rev = "v${version}";
+    hash = "sha256-zJe/hCdGVqs2TTwxnceGVXt0ZFRheSRYzjSRHytYXks=";
+  };
+
+  cargoHash = "sha256-qRHxXlUDIpjhd/XeObnmEnjYk3SoiC56LWJUiut0BwY=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
+    with darwin.apple_sdk.frameworks;
+    [
+      Security
+      SystemConfiguration
+    ]
+  );
+
+  meta = {
+    description = "Public Key Addressable Resource Records (sovereign TLDs) ";
+    homepage = "https://github.com/pubky/pkarr";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ dpc ];
+    mainProgram = "pkarr-server";
+  };
+}
