From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memory-viewer: init at 1.0.0
Date: Sat, 25 May 2024 18:53:09 +0000
Message-ID: <314658.patch.10c33073d819@nixpkgs.nixlore.dev>
In-Reply-To: <314658@nixpkgs.nixlore.dev>
References: <314658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314658/commits/10c33073d819b0287d10ce15269209ba60fb9ade
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memory-viewer/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/me/memory-viewer/package.nix

diff --git a/pkgs/by-name/me/memory-viewer/package.nix b/pkgs/by-name/me/memory-viewer/package.nix
new file mode 100644
index 000000000000..02f42b2d06ce
--- /dev/null
+++ b/pkgs/by-name/me/memory-viewer/package.nix
@@ -0,0 +1,40 @@
+{
+  dmidecode,
+  dpkg,
+  fetchurl,
+  lib,
+  libndctl,
+  makeWrapper,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "memory-viewer";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://memory-viewer-bucket.s3.amazonaws.com/releases/${version}/mvmv-${version}-dragonfruit.x86_64.deb";
+    hash = "sha256-lOS4hTTVKxs+wlTKVPQdpb4o7os9N7dLGbKglmnzmJQ=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    dpkg
+  ];
+
+  installPhase = ''
+    mkdir $out
+    mv usr/bin $out/
+    wrapProgram $out/bin/mvmv \
+      --prefix PATH : "${lib.makeBinPath [ libndctl dmidecode ]}"
+  '';
+
+  meta = {
+    description = "Comprehensive Linux memory analysis tool";
+    homepage = "https://memverge.com/memoryviewer/";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.vinnymeller ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "mvmv";
+  };
+}
