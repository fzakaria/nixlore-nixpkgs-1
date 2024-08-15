From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libkazv: init at 0.7.0
Date: Thu, 15 Aug 2024 12:23:39 +0000
Message-ID: <334844.patch.3362afaee0d5@nixpkgs.nixlore.dev>
In-Reply-To: <334844@nixpkgs.nixlore.dev>
References: <334844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334844/commits/3362afaee0d57477b147fc438cf399980ac3ef9b
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkazv/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/li/libkazv/package.nix

diff --git a/pkgs/by-name/li/libkazv/package.nix b/pkgs/by-name/li/libkazv/package.nix
new file mode 100644
index 000000000000..f4d2afa5a317
--- /dev/null
+++ b/pkgs/by-name/li/libkazv/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  boost,
+  catch2_3,
+  cmake,
+  cryptopp,
+  immer,
+  lager,
+  libcpr,
+  libhttpserver,
+  libmicrohttpd,
+  nlohmann_json,
+  olm,
+  pkg-config,
+  zug,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libkazv";
+  version = "0.7.0";
+
+  src = fetchFromGitLab {
+    domain = "lily-is.land";
+    owner = "kazv";
+    repo = "libkazv";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-bKujiuAR5otF7nc/BdVWVaEW9fSxdh2bcAgsQ5UO1Aw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    cryptopp
+    immer
+    lager
+    libcpr
+    libhttpserver
+    libmicrohttpd
+    olm
+    nlohmann_json
+    zug
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [ (lib.cmakeBool "libkazv_BUILD_TESTS" finalAttrs.doCheck) ];
+
+  doCheck = true;
+
+  checkInputs = [ catch2_3 ];
+
+  meta = {
+    description = "Matrix client sdk built upon lager and the value-oriented design it enables";
+    homepage = "https://lily-is.land/kazv/libkazv";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
