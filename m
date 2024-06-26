From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unarc: init at 0-unstable-2020-06-05
Date: Wed, 26 Jun 2024 16:59:14 +0000
Message-ID: <322687.patch.a34426699b71@nixpkgs.nixlore.dev>
In-Reply-To: <322687@nixpkgs.nixlore.dev>
References: <322687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322687/commits/a34426699b7131b5fe120f97dad2044bfe8f63fc
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/un/unarc/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/un/unarc/package.nix

diff --git a/pkgs/by-name/un/unarc/package.nix b/pkgs/by-name/un/unarc/package.nix
new file mode 100644
index 000000000000..5b1829ab5cae
--- /dev/null
+++ b/pkgs/by-name/un/unarc/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  unstableGitUpdater,
+  fetchFromGitHub,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "unarc";
+  version = "0-unstable-2020-06-05";
+
+  src = fetchFromGitHub {
+    owner = "xredor";
+    repo = "unarc";
+    rev = "adc333d6cdd76d72da254cc80d766fbbcc683c95";
+    hash = "sha256-ysOei44P3K+aA+h73DuHlgwTKqQx/Xq8z+DefB6Qhcs=";
+  };
+
+  postPatch = ''
+    substituteInPlace 'CUI.h' \
+      --replace-fail 'fgets(answer, 256, stdin);' 'if (!fgets (answer, 256, stdin)) return FALSE;' \
+      --replace-fail 'printf (help)' 'printf ("%s", help)'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m755 unarc $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Unpacker for ArC (FreeArc) archives ('ArC\\1' header)";
+    homepage = "https://github.com/xredor/unarc";
+    license = lib.licenses.unfree; # unknown
+    maintainers = [ lib.maintainers.lucasew ];
+    mainProgram = "unarc";
+  };
+}
