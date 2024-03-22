From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koruri: init at 20210720
Date: Fri, 22 Mar 2024 05:29:54 +0000
Message-ID: <297950.patch.bf1428225f79@nixpkgs.nixlore.dev>
In-Reply-To: <297950@nixpkgs.nixlore.dev>
References: <297950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297950/commits/bf1428225f7955c5d26f3a54f9c7c154b18ce24a
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koruri/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ko/koruri/package.nix

diff --git a/pkgs/by-name/ko/koruri/package.nix b/pkgs/by-name/ko/koruri/package.nix
new file mode 100644
index 000000000000..412b4a0fa152
--- /dev/null
+++ b/pkgs/by-name/ko/koruri/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "koruri";
+  version = "20210720";
+
+  src = fetchFromGitHub {
+    owner = "Koruri";
+    repo = "Koruri";
+    rev = version;
+    hash = "sha256-zL9UtT15mWvsXgGJqbTs6cOsQaoh/0AIAyQ5z7JpTXk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 *.ttf -t $out/share/fonts/koruri
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Japanese TrueType font obtained by mixing M+ FONTS and Open Sans";
+    homepage = "https://github.com/Koruri/Koruri";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ haruki7049 ];
+    platforms = platforms.all;
+  };
+}
