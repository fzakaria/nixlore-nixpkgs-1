From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libspeechprovider: init at 1.0.3
Date: Sat, 11 Jan 2025 00:18:04 +0000
Message-ID: <372795.patch.c3e488cb5cbd@nixpkgs.nixlore.dev>
In-Reply-To: <372795@nixpkgs.nixlore.dev>
References: <372795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372795/commits/c3e488cb5cbd4df92379ffe39bc4b186a44d5fa1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/project-spiel/libspeechprovider
---
 pkgs/by-name/li/libspeechprovider/package.nix | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/li/libspeechprovider/package.nix

diff --git a/pkgs/by-name/li/libspeechprovider/package.nix b/pkgs/by-name/li/libspeechprovider/package.nix
new file mode 100644
index 000000000000..b52e912a38c2
--- /dev/null
+++ b/pkgs/by-name/li/libspeechprovider/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  gobject-introspection,
+  gi-docgen,
+  glib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libspeechprovider";
+  version = "1.0.3";
+
+  outputs = [
+    "out"
+    "dev"
+    # "devdoc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "project-spiel";
+    repo = "libspeechprovider";
+    rev = "SPEECHPROVIDER_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}}";
+    hash = "sha256-OUIK2PWnAh6zEqYV8a/YJw8L0bsewA5wnD3rEbIFZ3U=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    gobject-introspection
+    gi-docgen
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  strictDeps = true;
+
+  # postFixup = ''
+  #   # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+  #   moveToOutput "share/doc" "$devdoc"
+  # '';
+
+  meta = {
+    description = "Speech Provider Resources";
+    homepage = "https://github.com/project-spiel/libspeechprovider";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    platforms = lib.platforms.unix;
+  };
+})
