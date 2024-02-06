From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stripzip-rs: init at 0.0.2
Date: Tue, 06 Feb 2024 20:34:04 +0000
Message-ID: <286805.patch.ee881b870911@nixpkgs.nixlore.dev>
In-Reply-To: <286805@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805/commits/ee881b870911c670751ecaecc14b1f5ef93022f8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stripzip-rs/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/st/stripzip-rs/package.nix

diff --git a/pkgs/by-name/st/stripzip-rs/package.nix b/pkgs/by-name/st/stripzip-rs/package.nix
new file mode 100644
index 000000000000..dd2807c3f75e
--- /dev/null
+++ b/pkgs/by-name/st/stripzip-rs/package.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "stripzip-rs";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "TomaSajt";
+    repo = "stripzip-rs";
+    rev = "v${version}";
+    hash = "sha256-uCHpnvbqFCs3g1ENxEwKspRuTH99QJGimZSo2XPiJGQ=";
+  };
+
+  cargoHash = "sha256-H/oKxRVpX5SIkGpQ0IKkVHpjLXRmGCUuNp9v+wjKQq8=";
+
+  meta = {
+    description = "A tool which removes metadata and unnecessary entries from ZIP archives.";
+    homepage = "https://github.com/TomaSajt/stripzip-rs";
+    license = lib.licenses.mit;
+    mainProgram = "stripzip-rs";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
