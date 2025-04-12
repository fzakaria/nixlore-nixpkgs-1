From: "dabao1955" <dabao1955@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruri: init at 3.8
Date: Sat, 12 Apr 2025 07:48:21 +0000
Message-ID: <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
In-Reply-To: <398079@nixpkgs.nixlore.dev>
References: <398079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398079/commits/8d568e70ed6e475cf79dad470d9d2ee8e63a88a8
X-GitHub-Login: dabao1955
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruri/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ru/ruri/package.nix

diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
new file mode 100644
index 000000000000..ed39092e3688
--- /dev/null
+++ b/pkgs/by-name/ru/ruri/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libcap,
+  libseccomp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ruri";
+  version = "3.8";
+
+  src = fetchFromGitHub {
+    owner = "Moe-hacker";
+    repo = "ruri";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = false;
+    sha256 = "sha256-gf+WJPGeLbMntBk8ryTSsV9L4J3N4Goh9eWBIBj5FA4=";
+  };
+
+  buildInputs = [
+    libcap
+    libseccomp
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ruri $out/bin/ruri
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Self-contained Linux container implementation";
+    homepage = "https://wiki.crack.moe/ruri";
+    downloadPage = "https://github.com/Moe-hacker/ruri";
+    changelog = "https://github.com/Moe-hacker/ruri/releases/tag/v${finalAttrs.version}";
+    mainProgram = "ruri";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.dabao1955 ];
+  };
+})
