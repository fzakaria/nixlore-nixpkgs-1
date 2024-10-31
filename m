From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] evremap: init at 0-unstable-2024-06-17
Date: Thu, 31 Oct 2024 22:13:07 +0000
Message-ID: <352720.patch.1a118d8c4af0@nixpkgs.nixlore.dev>
In-Reply-To: <352720@nixpkgs.nixlore.dev>
References: <352720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352720/commits/1a118d8c4af04e90cc855fcbabe31448ce424f77
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evremap/package.nix | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ev/evremap/package.nix

diff --git a/pkgs/by-name/ev/evremap/package.nix b/pkgs/by-name/ev/evremap/package.nix
new file mode 100644
index 000000000000..8771aac00093
--- /dev/null
+++ b/pkgs/by-name/ev/evremap/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libevdev,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage {
+  pname = "evremap";
+  version = "0-unstable-2024-06-17";
+
+  src = fetchFromGitHub {
+    owner = "wez";
+    repo = "evremap";
+    rev = "cc618e8b973f5c6f66682d1477b3b868a768c545";
+    hash = "sha256-aAAnlGlSFPOK3h8UuAOlFyrKTEuzbyh613IiPE7xWaA=";
+  };
+
+  cargoHash = "sha256-uFej58+51+JX36K1Rr1ZmBe7rHojOjmTO2VWINS6MvU=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libevdev ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Keyboard input remapper for Linux/Wayland systems";
+    homepage = "https://github.com/wez/evremap";
+    maintainers = with lib.maintainers; [ pluiedev ];
+    license = with lib.licenses; [ mit ];
+    mainProgram = "evremap";
+  };
+}
