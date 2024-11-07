From: "schrobingus" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macmon: init at v0.3.3
Date: Thu, 07 Nov 2024 23:09:00 +0000
Message-ID: <354348.patch.2e0d91096696@nixpkgs.nixlore.dev>
In-Reply-To: <354348@nixpkgs.nixlore.dev>
References: <354348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354348/commits/2e0d910966964407c76be410c1685e0cf9f1d1c5
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macmon/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ma/macmon/package.nix

diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
new file mode 100644
index 000000000000..3b63efd27bf6
--- /dev/null
+++ b/pkgs/by-name/ma/macmon/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "macmon";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "vladkens";
+    repo = "macmon";
+    rev = "v${version}";
+    hash = "sha256-COpEjK1LUwGzhSgD09D4gx+MtS2hT0qt06rTPT8JQiQ=";
+  };
+
+  cargoHash = "sha256-DTkpFGl8kTWttFGKTCpny2L0IRrCgpnnXaKIFoxWrW4=";
+
+  meta = {
+    homepage = "https://github.com/vladkens/macmon";
+    description = "Sudoless performance monitoring for Apple Silicon processors";
+    platforms = [ "aarch64-darwin" ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ schrobingus ];
+  };
+}
