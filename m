From: "rypervenche" <git@ryper.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cns11643-kai: init at 0-unstable-2025-01-13
Date: Mon, 09 Dec 2024 01:05:24 +0000
Message-ID: <363429.patch.53249b4d4ba2@nixpkgs.nixlore.dev>
In-Reply-To: <363429@nixpkgs.nixlore.dev>
References: <363429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363429/commits/53249b4d4ba29968d0d87bc3a5260ee2c91f655f
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cns11643-kai/package.nix | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/cn/cns11643-kai/package.nix

diff --git a/pkgs/by-name/cn/cns11643-kai/package.nix b/pkgs/by-name/cn/cns11643-kai/package.nix
new file mode 100644
index 000000000000..04befdc176fd
--- /dev/null
+++ b/pkgs/by-name/cn/cns11643-kai/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "cns11643-kai";
+  version = "0-unstable-2025-01-13";
+
+  src = fetchFromGitHub {
+    owner = "rypervenche";
+    repo = "cns11643-fonts";
+    rev = "refs/tags/${version}";
+    hash = "sha256-A/4iwNvyzOYEpBzxKeq1xM/6aU6EOCATAr0lQlyckKQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 TW-Kai*.ttf -t $out/share/fonts/truetype/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Chinese TrueType Kai font by Ministry of Education of Taiwan government";
+    homepage = "https://www.cns11643.gov.tw/";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers.rypervenche ];
+    platforms = lib.platforms.all;
+  };
+}
