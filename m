From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotherside: init at 0.9.0
Date: Mon, 27 Jan 2025 02:03:08 +0000
Message-ID: <377190.patch.4274ff3b5075@nixpkgs.nixlore.dev>
In-Reply-To: <377190@nixpkgs.nixlore.dev>
References: <377190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377190/commits/4274ff3b5075254534ff6dba8e53362b0b17b28c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
Co-authored-by: Donovan Glover <donovan@dglover.co>
Co-authored-by: toastal <toastal@posteo.net>
---
 pkgs/by-name/do/dotherside/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100755 pkgs/by-name/do/dotherside/package.nix

diff --git a/pkgs/by-name/do/dotherside/package.nix b/pkgs/by-name/do/dotherside/package.nix
new file mode 100755
index 000000000000..f4457f0ed127
--- /dev/null
+++ b/pkgs/by-name/do/dotherside/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dotherside";
+  version = "0.9.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "filcuc";
+    repo = "dotherside";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o6RMjJz9vtfCsm+F9UYIiYPEaQn+6EU5jOTLhNHCwo4=";
+  };
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtquickcontrols2
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  meta = with lib; {
+    description = "C language library for creating bindings for the Qt QML language";
+    homepage = "https://filcuc.github.io/dotherside";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ toastal ];
+  };
+})
