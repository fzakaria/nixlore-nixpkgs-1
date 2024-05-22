From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] cups-filters2: init at 2.0.1
Date: Wed, 22 May 2024 17:58:36 +0000
Message-ID: <313745.patch.996412807062@nixpkgs.nixlore.dev>
In-Reply-To: <313745@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745/commits/9964128070623b0f7064ff1119c9ec566434772c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-filters2/package.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/cu/cups-filters2/package.nix

diff --git a/pkgs/by-name/cu/cups-filters2/package.nix b/pkgs/by-name/cu/cups-filters2/package.nix
new file mode 100644
index 000000000000..7d5429195081
--- /dev/null
+++ b/pkgs/by-name/cu/cups-filters2/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  cups,
+  cups-filters, # Because cups-filters provides libcupsfilters
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cups-filters2";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "cups-filters";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-bLOl64bdeZ10JLcQ7GbU+VffJu3Lzo0ves7O7GQIOWY=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    cups.dev
+  ];
+  buildInputs = [
+    cups
+    cups-filters
+  ];
+})
