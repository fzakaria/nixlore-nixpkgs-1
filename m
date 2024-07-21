From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] date: init at 3.0.1
Date: Sun, 21 Jul 2024 07:31:41 +0000
Message-ID: <328849.patch.fbc8a9ccffb7@nixpkgs.nixlore.dev>
In-Reply-To: <328849@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849/commits/fbc8a9ccffb796546bccd3e011c74b563f03cf4a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

date
---
 pkgs/by-name/da/date/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/da/date/package.nix

diff --git a/pkgs/by-name/da/date/package.nix b/pkgs/by-name/da/date/package.nix
new file mode 100644
index 000000000000..100daf45708c
--- /dev/null
+++ b/pkgs/by-name/da/date/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "date";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "HowardHinnant";
+    repo = "date";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-ZSjeJKAcT7mPym/4ViDvIR9nFMQEBCSUtPEuMO27Z+I=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://github.com/HowardHinnant/date";
+    description = "Date and time library based on the C++11/14/17 <chrono> header";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    license = lib.licenses.mit;
+  };
+})
