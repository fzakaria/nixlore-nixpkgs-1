From: "gs-101" <172639817+gs-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust-stakeholder: init at 2025-03-17
Date: Mon, 17 Mar 2025 20:25:41 +0000
Message-ID: <390752.patch.bbddfab65091@nixpkgs.nixlore.dev>
In-Reply-To: <390752@nixpkgs.nixlore.dev>
References: <390752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390752/commits/bbddfab65091c92eca257416279b862938e5a1ef
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-stakeholder/package.nix | 28 ++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-stakeholder/package.nix

diff --git a/pkgs/by-name/ru/rust-stakeholder/package.nix b/pkgs/by-name/ru/rust-stakeholder/package.nix
new file mode 100644
index 000000000000..2fbb7cd8a1d2
--- /dev/null
+++ b/pkgs/by-name/ru/rust-stakeholder/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rust-stakeholder";
+  version = "0.1.0-unstable-2025-03-17";
+
+  src = fetchFromGitHub {
+    owner = "giacomo-b";
+    repo = "rust-stakeholder";
+    rev = "3717557bd297b16ce4a40bd9cea3fb6167ce338d";
+    hash = "sha256-gm9VH8aegJ71MroxgtokSi4lo/eqAjtHaO42ewBJccQ=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-p3E4Yk7sDI6u5dv8bxRyE/Hj3kOIU54EYodX4PG23Dw=";
+
+  meta = {
+    description = "Nonsensical terminal output generator that comes in various developer flavors";
+    homepage = "https://github.com/giacomo-b/rust-stakeholder";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gs-101 ];
+    mainProgram = "rust-stakeholder";
+  };
+}
