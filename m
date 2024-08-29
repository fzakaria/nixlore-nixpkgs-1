From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testlib: init at 0.9.41
Date: Thu, 29 Aug 2024 01:37:26 +0000
Message-ID: <338072.patch.3495206296cf@nixpkgs.nixlore.dev>
In-Reply-To: <338072@nixpkgs.nixlore.dev>
References: <338072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338072/commits/3495206296cf624f37d300fd656d0098bf8b2b65
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testlib/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/te/testlib/package.nix

diff --git a/pkgs/by-name/te/testlib/package.nix b/pkgs/by-name/te/testlib/package.nix
new file mode 100644
index 000000000000..9adb20ca208c
--- /dev/null
+++ b/pkgs/by-name/te/testlib/package.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  stdenvNoCC,
+  lib,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "testlib";
+  version = "0.9.41";
+
+  src = fetchFromGitHub {
+    owner = "MikeMirzayanov";
+    repo = "testlib";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-AttzDYLDlpfL3Zvds6yBR/m6W/3UZKR+1LVylqOTQcw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dt $out/include/testlib testlib.h
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++ library to develop competitive programming problems";
+    homepage = "https://github.com/MikeMirzayanov/testlib";
+    changelog = "https://github.com/MikeMirzayanov/testlib/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.all;
+  };
+})
