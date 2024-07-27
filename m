From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilex: init at 2.530
Date: Sat, 27 Jul 2024 01:52:38 +0000
Message-ID: <330307.patch.04851a974b71@nixpkgs.nixlore.dev>
In-Reply-To: <330307@nixpkgs.nixlore.dev>
References: <330307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330307/commits/04851a974b7187070dd5c3aa858fc80788296a1d
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilex/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/li/lilex/package.nix

diff --git a/pkgs/by-name/li/lilex/package.nix b/pkgs/by-name/li/lilex/package.nix
new file mode 100644
index 000000000000..1e7c316babe7
--- /dev/null
+++ b/pkgs/by-name/li/lilex/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "lilex";
+  version = "2.530";
+
+  src = fetchurl {
+    url = "https://github.com/mishamyrt/Lilex/releases/download/${version}/Lilex.zip";
+    hash = "sha256-sBn8DaXj7OXHNaoEAhjTuMmUVUbS0zNZi1h7EjembEo=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    unzip $src
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} +
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Open source programming font";
+    homepage = "https://github.com/mishamyrt/Lilex";
+    license = licenses.ofl;
+    maintainers = with maintainers; [ redyf ];
+    platforms = platforms.all;
+  };
+}
