From: "Ezri Zhu" <me@ezrizhu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] efingerd: init at 1.6.5
Date: Sun, 18 May 2025 09:57:02 +0000
Message-ID: <408311.patch.45358bf81040@nixpkgs.nixlore.dev>
In-Reply-To: <408311@nixpkgs.nixlore.dev>
References: <408311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408311/commits/45358bf81040368354d0fa3bd2362e6af5f89017
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efingerd/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ef/efingerd/package.nix

diff --git a/pkgs/by-name/ef/efingerd/package.nix b/pkgs/by-name/ef/efingerd/package.nix
new file mode 100644
index 000000000000..f19157fba3c3
--- /dev/null
+++ b/pkgs/by-name/ef/efingerd/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  libident,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "efingerd";
+  version = "1.6.5";
+  src = fetchzip {
+    url = "https://kassiopeia.juls.savba.sk/~garabik/software/${pname}/${pname}_${version}.tar.gz";
+    curlOpts = "-k";
+    hash = "sha256-mtv6dZOHYF8EyM75R57ywS8bdkY14I1Hs1C7aP67yas=";
+  };
+  nativeBuildInputs = [
+    libident
+    versionCheckHook
+  ];
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace '/usr/lib/libident.a' '${libident}/lib/libident.a'
+
+    substituteInPlace Makefile \
+      --replace 'CFLAGS = -O2 -Wall -Wsurprising' 'CFLAGS = -O2 -Wall -Wsurprising -fcommon'
+  '';
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/sbin
+
+    install -Dm755 efingerd $out/sbin/efingerd
+
+    runHook postInstall
+  '';
+  doInstallCheck = true;
+  # The binary is silly and still prints 1.6.4
+  preVersionCheck = ''
+    export version=1.6.4
+  '';
+  meta = with lib; {
+    homepage = "https://kassiopeia.juls.savba.sk/~garabik/software/efingerd.html";
+    description = "finger daemon that gives you complete control over what to send";
+    mainProgram = "efingerd";
+    maintainers = with maintainers; [
+      ezrizhu
+    ];
+    license = with licenses; [ gpl2 ];
+    platforms = platforms.linux;
+  };
+}
