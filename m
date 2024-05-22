From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pappl-retrofit: init at 1.0b2
Date: Wed, 22 May 2024 17:58:38 +0000
Message-ID: <313745.patch.f7e839e46dd5@nixpkgs.nixlore.dev>
In-Reply-To: <313745@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745/commits/f7e839e46dd5a3fd3f40e155a60920e315a33719
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pappl-retrofit/package.nix | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pa/pappl-retrofit/package.nix

diff --git a/pkgs/by-name/pa/pappl-retrofit/package.nix b/pkgs/by-name/pa/pappl-retrofit/package.nix
new file mode 100644
index 000000000000..43c9073b3ef9
--- /dev/null
+++ b/pkgs/by-name/pa/pappl-retrofit/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pappl,
+  pkg-config,
+  cups,
+  cups-filters,
+  libppd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pappl-retrofit";
+  version = "1.0b2";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "pappl-retrofit";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-YBU1uFleyDsseHnEnbEd4XFL/4NF2WTMK3kNDZjyBaY=/";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    cups.dev
+  ];
+  buildInputs = [
+    pappl
+    cups
+    cups-filters
+    libppd
+  ];
+})
