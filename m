From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper-reapack-extension: init at 1.2.5
Date: Wed, 19 Feb 2025 01:15:54 +0000
Message-ID: <383221.patch.53dd5df0778b@nixpkgs.nixlore.dev>
In-Reply-To: <383221@nixpkgs.nixlore.dev>
References: <383221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383221/commits/53dd5df0778bfba9fa040219824ead42006ceec5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/reaper-reapack-extension/darwin.nix    | 36 ++++++++++++
 .../re/reaper-reapack-extension/linux.nix     | 57 +++++++++++++++++++
 .../re/reaper-reapack-extension/package.nix   | 27 +++++++++
 3 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/re/reaper-reapack-extension/darwin.nix
 create mode 100644 pkgs/by-name/re/reaper-reapack-extension/linux.nix
 create mode 100644 pkgs/by-name/re/reaper-reapack-extension/package.nix

diff --git a/pkgs/by-name/re/reaper-reapack-extension/darwin.nix b/pkgs/by-name/re/reaper-reapack-extension/darwin.nix
new file mode 100644
index 000000000000..d44bf2c324bb
--- /dev/null
+++ b/pkgs/by-name/re/reaper-reapack-extension/darwin.nix
@@ -0,0 +1,36 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  pname,
+  version,
+  meta,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    meta
+    ;
+  src = fetchurl {
+    url =
+      let
+        arch = if stdenvNoCC.hostPlatform.system == "x86_64-darwin" then "x86_64" else "arm64";
+      in
+      "https://github.com/cfillion/reapack/releases/download/v${finalAttrs.version}/reaper_reapack-${arch}.dylib";
+    hash =
+      {
+        x86_64-darwin = "sha256-slLzjIWpEzOn4GAcRwb6WdJSVExuQK0cVgHgd7qM4oE=";
+        aarch64-darwin = "sha256-eFKEUuTUWE4Wp/vWVrvTbK78U6TicvRXSWggVAH2Og4=";
+      }
+      .${stdenvNoCC.hostPlatform.system};
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D * -t $out/UserPlugins
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/by-name/re/reaper-reapack-extension/linux.nix b/pkgs/by-name/re/reaper-reapack-extension/linux.nix
new file mode 100644
index 000000000000..04fd22b25267
--- /dev/null
+++ b/pkgs/by-name/re/reaper-reapack-extension/linux.nix
@@ -0,0 +1,57 @@
+{
+  boost,
+  catch2_3,
+  cmake,
+  curl,
+  fetchFromGitHub,
+  git,
+  libxml2,
+  openssl,
+  php,
+  ruby,
+  sqlite,
+  stdenv,
+  zlib,
+
+  pname,
+  version,
+  meta,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    meta
+    ;
+
+  src = fetchFromGitHub {
+    owner = "cfillion";
+    repo = "reapack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RhXAjTNAJegeCJaYkvwJedZrXRA92dQ0EeHJr9ngeCg=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    git
+    php
+    ruby
+  ];
+
+  buildInputs = [
+    boost
+    catch2_3
+    curl
+    libxml2
+    openssl
+    sqlite
+    zlib
+  ];
+
+  cmakeFlags = [ "-Wno-dev" ];
+
+})
diff --git a/pkgs/by-name/re/reaper-reapack-extension/package.nix b/pkgs/by-name/re/reaper-reapack-extension/package.nix
new file mode 100644
index 000000000000..1f5bafa0574c
--- /dev/null
+++ b/pkgs/by-name/re/reaper-reapack-extension/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenvNoCC,
+  callPackage,
+}:
+let
+  p = if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix;
+in
+callPackage p {
+  pname = "reaper-reapack-extension";
+  version = "1.2.5";
+  meta = {
+    description = "Package manager for REAPER";
+    homepage = "https://reapack.com/";
+    license = with lib.licenses; [
+      lgpl3Plus
+      gpl3Plus
+    ];
+    maintainers = with lib.maintainers; [ pancaek ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+}
