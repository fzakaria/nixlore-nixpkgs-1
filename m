From: "mrtnvgr" <root@unixis.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m8c: init at 1.7.8
Date: Wed, 04 Dec 2024 06:15:38 +0000
Message-ID: <361671.patch.bb2a1fd9b091@nixpkgs.nixlore.dev>
In-Reply-To: <361671@nixpkgs.nixlore.dev>
References: <361671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361671/commits/bb2a1fd9b091da3aba7ef31f2297eacd906b6881
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m8/m8c/package.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/m8/m8c/package.nix

diff --git a/pkgs/by-name/m8/m8c/package.nix b/pkgs/by-name/m8/m8c/package.nix
new file mode 100644
index 000000000000..78891d527cdb
--- /dev/null
+++ b/pkgs/by-name/m8/m8c/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  SDL2,
+  libserialport,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "m8c";
+  version = "1.7.8";
+
+  src = fetchFromGitHub {
+    owner = "laamaa";
+    repo = "m8c";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kUXNtAO8yUBeBg1NEwk+3jB7lL8ITm5hmXiemTUWbGc=";
+  };
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    SDL2
+    libserialport
+  ];
+
+  meta = {
+    description = "Cross-platform M8 tracker headless client";
+    homepage = "https://github.com/laamaa/m8c";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mrtnvgr ];
+    mainProgram = "m8c";
+  };
+})
