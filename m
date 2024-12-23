From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colo: init at 0.4.1
Date: Mon, 23 Dec 2024 15:13:57 +0000
Message-ID: <367664.patch.0939c4c45c9b@nixpkgs.nixlore.dev>
In-Reply-To: <367664@nixpkgs.nixlore.dev>
References: <367664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367664/commits/0939c4c45c9bd178b2c8b1425fcb938126d37ce9
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colo/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/co/colo/package.nix

diff --git a/pkgs/by-name/co/colo/package.nix b/pkgs/by-name/co/colo/package.nix
new file mode 100644
index 000000000000..cd84c3f1cef8
--- /dev/null
+++ b/pkgs/by-name/co/colo/package.nix
@@ -0,0 +1,26 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "colo";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "Aloso";
+    repo = "colo";
+    tag = "v${version}";
+    hash = "sha256-ocGzZR4gM2sInXccbHxh7Vf0kcZTZOnVW0KM6zp/pR8=";
+  };
+
+  cargoHash = "sha256-HjEYC7FUHpxNWy/nUVO65O3f/RdT9hYZc3TpcqP3SSM=";
+
+  meta = {
+    description = "Displays colors in various color spaces";
+    homepage = "https://aloso.github.io/colo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ llakala ];
+  };
+}
