From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] windowmaker.dockapps.cputnik: init
Date: Tue, 20 Aug 2024 01:10:55 +0000
Message-ID: <335961.patch.47997c8c8549@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/47997c8c8549407622e07b0359506619ea7ff53e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../windowmaker/dockapps/cputnik/package.nix  | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowmaker/dockapps/cputnik/package.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/cputnik/package.nix b/pkgs/by-name/wi/windowmaker/dockapps/cputnik/package.nix
new file mode 100644
index 000000000000..e076f6c0d463
--- /dev/null
+++ b/pkgs/by-name/wi/windowmaker/dockapps/cputnik/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  libX11,
+  libXext,
+  libXpm,
+  stdenv,
+  windowmaker,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cputnik";
+  inherit (finalAttrs.src) version;
+
+  src = windowmaker.dockapps.dockapps-sources;
+
+  sourceRoot = "${finalAttrs.src.name}/cputnik/src";
+
+  buildInputs = [
+    libX11
+    libXext
+    libXpm
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  strictDeps = true;
+
+  # TODO: convert to __structuredAttrs
+  preBuild = ''
+    makeFlagsArray+=(
+      INCS="-I${libX11.dev}/include -I${libXext.dev}/include -I${libXpm.dev}/include"
+      LIBS="-L${libX11}/lib -L${libXext}/lib -L${libXpm}/lib -lX11 -lXpm -lXext"
+    )
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin/ cputnik
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.dockapps.net/cputnik";
+    description = "CPU and memory monitor";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "cputnik";
+    inherit (windowmaker.meta) maintainers platforms;
+  };
+})
