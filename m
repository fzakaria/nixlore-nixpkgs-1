From: "Bruno Bzeznik" <Bruno.Bzeznik@imag.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bio-gappa: init at 0.8.4
Date: Thu, 14 Mar 2024 18:08:19 +0000
Message-ID: <295944.patch.8199516be8d5@nixpkgs.nixlore.dev>
In-Reply-To: <295944@nixpkgs.nixlore.dev>
References: <295944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295944/commits/8199516be8d5b1d23ecfc59dae8df9823a5b911b
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/bi/bio-gappa/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/bi/bio-gappa/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/bi/bio-gappa/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Fixed package name

Update pkgs/by-name/bi/bio-gappa/package.nix

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>

Update pkgs/by-name/bi/bio-gappa/package.nix

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>

Reformatted with nixfmt-rfc-style
---
 pkgs/by-name/bi/bio-gappa/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/bi/bio-gappa/package.nix

diff --git a/pkgs/by-name/bi/bio-gappa/package.nix b/pkgs/by-name/bi/bio-gappa/package.nix
new file mode 100644
index 000000000000..da1c70583844
--- /dev/null
+++ b/pkgs/by-name/bi/bio-gappa/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  autoconf,
+  pkg-config,
+  libz,
+  bzip2,
+  xz,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bio-gappa";
+  version = "0.8.4";
+
+  src = fetchFromGitHub {
+    owner = "lczech";
+    repo = "gappa";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VAp9e5Cu3tTeWSOTZ8kPG1eOyocYZiJsy/s+MWbCMLI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    autoconf
+  ];
+
+  buildInputs = [
+    libz
+    bzip2
+    xz
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -Dm755 ../bin/gappa $out/bin/gappa
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/lczech/gappa";
+    description = "Toolkit for analyzing and visualizing phylogenetic (placement) data";
+    longDescription = ''
+      gappa is a collection of commands for working with phylogenetic data. Its
+      main focus are evolutionary placements of short environmental sequences
+      on a reference phylogenetic tree. Such data are typically produced by
+      tools such as EPA-ng, RAxML-EPA or pplacer, and usually stored in jplace
+      files.
+    '';
+    platforms = platforms.all;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ bzizou ];
+    mainProgram = "gappa";
+  };
+})
