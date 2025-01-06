From: "ZarredFelicite" <zarred.f@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lowfi: init at 1.5.6
Date: Mon, 06 Jan 2025 04:35:03 +0000
Message-ID: <371342.patch.6fb189919b40@nixpkgs.nixlore.dev>
In-Reply-To: <371342@nixpkgs.nixlore.dev>
References: <371342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371342/commits/6fb189919b40a1bb55be3d30062361d968627c37
X-GitHub-Login: ZarredFelicite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lowfi/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/lo/lowfi/package.nix

diff --git a/pkgs/by-name/lo/lowfi/package.nix b/pkgs/by-name/lo/lowfi/package.nix
new file mode 100644
index 000000000000..fb5988e05ddd
--- /dev/null
+++ b/pkgs/by-name/lo/lowfi/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
+  darwin,
+  alsa-lib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lowfi";
+  version = "1.5.6";
+
+  src = fetchFromGitHub {
+    owner = "talwat";
+    repo = "lowfi";
+    tag = version;
+    hash = "sha256-pfvTOoWsXukZTfev9+Ifcp3YYIqtYZgmEVPHuqD4IsM=";
+  };
+
+  cargoHash = "sha256-TGj3xH18xanhA25r+gTtLPa7KQKS9WEyGl412pnFZdw=";
+
+  buildFeatures = [ "mpris" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs =
+    [
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ];
+
+  meta = {
+    description = "Extremely simple lofi player";
+    homepage = "https://github.com/talwat/lowfi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ zsenai ];
+    mainProgram = "lowfi";
+  };
+}
