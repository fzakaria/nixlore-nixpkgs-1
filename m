From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ynetd: init at 2024.02.17
Date: Mon, 17 Mar 2025 21:30:42 +0000
Message-ID: <390772.patch.6bb007e03c71@nixpkgs.nixlore.dev>
In-Reply-To: <390772@nixpkgs.nixlore.dev>
References: <390772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390772/commits/6bb007e03c71829da5415a9bc2a79fb837d57766
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yn/ynetd/package.nix | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/yn/ynetd/package.nix

diff --git a/pkgs/by-name/yn/ynetd/package.nix b/pkgs/by-name/yn/ynetd/package.nix
new file mode 100644
index 000000000000..ce4cc7fa2c30
--- /dev/null
+++ b/pkgs/by-name/yn/ynetd/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ynetd";
+  version = "2024.02.17";
+
+  src = fetchurl {
+    url = "https://yx7.cc/code/ynetd/ynetd-2024.02.17.tar.xz";
+    hash = "sha256-7gioQ0r0LlUftIWKRwTqeZQl0GtskcRKaEE5z6A0S24=";
+  };
+
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace Makefile --replace-fail "-Wl,-z,relro,-z,now" ""
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ynetd $out/bin/ynetd
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Small server for binding programs to TCP ports";
+    homepage = "https://yx7.cc/code/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.haylin ];
+    mainProgram = "ynetd";
+  };
+})
