From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] turn-rs: init at 3.1.0
Date: Mon, 02 Sep 2024 03:06:11 +0000
Message-ID: <338928.patch.15c45598e232@nixpkgs.nixlore.dev>
In-Reply-To: <338928@nixpkgs.nixlore.dev>
References: <338928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338928/commits/15c45598e232e37cc140fa3381bd3412a266e918
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turn-rs/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/tu/turn-rs/package.nix

diff --git a/pkgs/by-name/tu/turn-rs/package.nix b/pkgs/by-name/tu/turn-rs/package.nix
new file mode 100644
index 000000000000..f8718aeefd73
--- /dev/null
+++ b/pkgs/by-name/tu/turn-rs/package.nix
@@ -0,0 +1,32 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "turn-rs";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mycrl";
+    repo = "turn-rs";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-uXMRDgSHrwT6+kejWRSE1WjXO8LaOR+fnffIXcL3A4I=";
+  };
+
+  cargoHash = "sha256-gO2vuOQMvl6KYp529k3CYDyma5ECzOr/lcSvP4OpUUo=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pure rust implemented turn server";
+    homepage = "https://github.com/mycrl/turn-rs";
+    changelog = "https://github.com/mycrl/turn-rs/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "turn-server";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.linux;
+  };
+}
