From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tnscmd10g: init at 1.3
Date: Tue, 16 Jul 2024 05:08:16 +0000
Message-ID: <327560.patch.4142d58ca53a@nixpkgs.nixlore.dev>
In-Reply-To: <327560@nixpkgs.nixlore.dev>
References: <327560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327560/commits/4142d58ca53a5127e89de9d38b0846d929368554
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tn/tnscmd10g/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/tn/tnscmd10g/package.nix

diff --git a/pkgs/by-name/tn/tnscmd10g/package.nix b/pkgs/by-name/tn/tnscmd10g/package.nix
new file mode 100644
index 000000000000..51272c6d3213
--- /dev/null
+++ b/pkgs/by-name/tn/tnscmd10g/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, perl
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tnscmd10g";
+  version = "1.3";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "tnscmd10g";
+    rev = "upstream/${finalAttrs.version}";
+    hash = "sha256-hh1am/TdLcd3w4tvrYA4nL/kgRdEwQhi6yCKSx6eNQg=";
+  };
+
+  buildInputs = [
+    perl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D tnscmd10g $out/bin/tnscmd10g
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tool to enumerate the oracle tnslsnr process (1521/tcp)";
+    homepage = "http://www.red-database-security.com";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "tnscmd10g";
+    maintainers = with lib.maintainers; [ emilytrau ];
+    platforms = lib.platforms.all;
+  };
+})
