From: "Theo Paris" <theo@tinted.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wild: init at 0.5.0
Date: Sat, 31 May 2025 02:42:27 +0000
Message-ID: <412558.patch.45cebcb0132b@nixpkgs.nixlore.dev>
In-Reply-To: <412558@nixpkgs.nixlore.dev>
References: <412558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412558/commits/45cebcb0132b30624072641741aa3af163b6d6e3
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wild/package.nix | 39 ++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/wi/wild/package.nix

diff --git a/pkgs/by-name/wi/wild/package.nix b/pkgs/by-name/wi/wild/package.nix
new file mode 100644
index 000000000000..26d9d28a99c9
--- /dev/null
+++ b/pkgs/by-name/wi/wild/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wild";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "davidlattimore";
+    repo = "wild";
+    tag = finalAttrs.version;
+    hash = "sha256-tVGvSd4aege3xz/CrEl98AwuEJlsM3nVVG0urTSajFQ=";
+  };
+
+  cargoHash = "sha256-dXIYJfjz6okiLJuX4ZHu0Ft2/9XDjCrvvl/eqeuvBkU=";
+
+  # Integration tests need lld
+  doCheck = false;
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = lib.optionals stdenv.hostPlatform.isUnix [
+    "fork"
+  ];
+
+  meta = {
+    description = "Fast linker for Linux";
+    homepage = "https://github.com/davidlattimore/wild";
+    license = [
+      lib.licenses.mit
+      lib.licenses.asl20
+    ];
+    maintainers = [ lib.maintainers.theoparis ];
+    platforms = lib.platforms.linux;
+  };
+})
