From: =?utf-8?q?Nikodem_Rabuli=C5=84ski?= <nikodem@rabulinski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangl: init at 1.1.5-unstable-2024-07-10
Date: Wed, 25 Sep 2024 17:19:03 +0000
Message-ID: <344480.patch.fba9cc1544fb@nixpkgs.nixlore.dev>
In-Reply-To: <344480@nixpkgs.nixlore.dev>
References: <344480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344480/commits/fba9cc1544fb09f3b77608d84ff0d2321d55c570
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangl/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ma/mangl/package.nix

diff --git a/pkgs/by-name/ma/mangl/package.nix b/pkgs/by-name/ma/mangl/package.nix
new file mode 100644
index 000000000000..699babd5ae4f
--- /dev/null
+++ b/pkgs/by-name/ma/mangl/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  glfw,
+  freetype,
+  pkg-config,
+  bzip2,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  pname = "mangl";
+  version = "1.1.5-unstable-2024-07-10";
+  src = fetchFromGitHub {
+    owner = "zigalenarcic";
+    repo = "mangl";
+    rev = "9d369fb0b9637969bbdfaafca73832fe8a31445b";
+    hash = "sha256-22JnflZtlkjI3wr6UHweb77pOk9cMwF+c6KORutCSDM=";
+  };
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    freetype
+    glfw
+    bzip2
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0555 mangl -t $out/bin
+    install -Dm0444 mangl.1 -t $out/man/man1
+    install -Dm0444 art/mangl.svg -t $out/share/icons/hicolor/scalable/apps
+    install -Dm0444 mangl.desktop -t $out/share/applications
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/zigalenarcic/mangl";
+    description = "A graphical man page viewer based on the mandoc library";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ nrabulinski ];
+    platforms = platforms.linux;
+    mainProgram = "mangl";
+  };
+}
