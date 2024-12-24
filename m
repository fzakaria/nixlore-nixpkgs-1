From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackbeard: init at 0-unstable-2024-01-02
Date: Tue, 24 Dec 2024 13:13:28 +0000
Message-ID: <367910.patch.82f89e0474d2@nixpkgs.nixlore.dev>
In-Reply-To: <367910@nixpkgs.nixlore.dev>
References: <367910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367910/commits/82f89e0474d2fc9bdfea2fc2d05e39fed197f909
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackbeard/package.nix | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/bl/blackbeard/package.nix

diff --git a/pkgs/by-name/bl/blackbeard/package.nix b/pkgs/by-name/bl/blackbeard/package.nix
new file mode 100644
index 000000000000..eee4245ef897
--- /dev/null
+++ b/pkgs/by-name/bl/blackbeard/package.nix
@@ -0,0 +1,54 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+  curl-impersonate-chrome,
+  pkg-config,
+  curl,
+}:
+
+buildGoModule rec {
+  pname = "blackbeard";
+  version = "0-unstable-2024-01-02";
+
+  src = fetchFromGitHub {
+    owner = "matheusfillipe";
+    repo = "BlackBeard";
+    rev = "788be485df436bf009e716c9918c395bda8d86f4";
+    hash = "sha256-2i7r3asDBEBSUVOR+n3C+DH2HLeE2sbVJp95jfE/UpQ=";
+  };
+
+  vendorHash = "sha256-4cUoI8OcBCUT3uqvmIduCj0My8LCVUoDvvAS21DR2Mo=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  preBuild = ''
+    export TEMP=$(mktemp -d)
+    pushd $TEMP
+    # curl-impersonate-chrome being a fork of curl emulating real browsers, and having to patch curl's existing pkgconfig file since curl-impersonate-chrome doesn't come with one
+    cp ${curl.dev}/lib/pkgconfig/libcurl.pc .
+    substituteInPlace libcurl.pc \
+      --replace-fail "${curl.out}" "${curl-impersonate-chrome}" \
+      --replace-fail "-lcurl" "-lcurl-impersonate-chrome"
+    popd
+    export PKG_CONFIG_PATH=$PKG_CONFIG_PATH:$TEMP
+  '';
+
+  doCheck = false;
+  # All tests need network
+
+  buildInputs = [
+    curl-impersonate-chrome
+  ];
+
+  meta = {
+    homepage = "https://github.com/matheusfillipe/blackbeard/";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    description = "API and CLI written in Go that scrapes content from video providers";
+    mainProgram = "blackbeard";
+  };
+}
