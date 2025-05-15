From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wtf: init at 0.5.7
Date: Thu, 15 May 2025 12:24:46 +0000
Message-ID: <407342.patch.2330c66b8abf@nixpkgs.nixlore.dev>
In-Reply-To: <407342@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342/commits/2330c66b8abfadd076921fa4f0230a94a421dce3
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtf/package.nix | 44 +++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/wt/wtf/package.nix

diff --git a/pkgs/by-name/wt/wtf/package.nix b/pkgs/by-name/wt/wtf/package.nix
new file mode 100644
index 000000000000..8b9428a3907c
--- /dev/null
+++ b/pkgs/by-name/wt/wtf/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  ninja,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wtf";
+  version = "0.5.7";
+
+  src = fetchFromGitHub {
+    owner = "0vercl0k";
+    repo = "wtf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lfPx9RQEW457VQkDbvu/D9EFZrdNLz2ToQ9dfa7+tzY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  sourceRoot = "source/src";
+
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+
+  installPhase = ''
+    install -Dm755 wtf $out/bin/wtf
+  '';
+
+  meta = {
+    description = "Cross-platform snapshot-based fuzzer";
+    homepage = "https://github.com/0vercl0k/wtf";
+    changelog = "https://github.com/0vercl0k/wtf/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "wtf";
+  };
+})
