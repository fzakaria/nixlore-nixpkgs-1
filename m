From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catnest: init at 0.2.1
Date: Thu, 11 Jul 2024 13:51:46 +0000
Message-ID: <326318.patch.7418a1571a4c@nixpkgs.nixlore.dev>
In-Reply-To: <326318@nixpkgs.nixlore.dev>
References: <326318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326318/commits/7418a1571a4ce6e6e7362eec4bf4246776a33900
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catnest/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ca/catnest/package.nix

diff --git a/pkgs/by-name/ca/catnest/package.nix b/pkgs/by-name/ca/catnest/package.nix
new file mode 100644
index 000000000000..3e2349818818
--- /dev/null
+++ b/pkgs/by-name/ca/catnest/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "catnest";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "eweOS";
+    repo = "catnest";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-/t1clnxBNU5lfTjtUbt5eOl5KPeAfG8Hq6jBVMqkkWY=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    $CC catnest.c -o catnest -std=gnu99
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 catnest -t $out/bin
+    installManPage catnest.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Small, single-file and POSIX-compatible substituion for systemd-sysusers";
+    homepage = "https://github.com/eweOS/catnest";
+    license = lib.licenses.mit;
+    mainProgram = "catnest";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
