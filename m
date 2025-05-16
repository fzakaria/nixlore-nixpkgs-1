From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csend: init at 0.1.1
Date: Fri, 16 May 2025 10:15:55 +0000
Message-ID: <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
In-Reply-To: <407578@nixpkgs.nixlore.dev>
References: <407578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407578/commits/071d9f93d15046c87713f68a14a96da153f86834
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/cs/csend/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/cs/csend/package.nix

diff --git a/pkgs/by-name/cs/csend/package.nix b/pkgs/by-name/cs/csend/package.nix
new file mode 100644
index 000000000000..7502077cd42b
--- /dev/null
+++ b/pkgs/by-name/cs/csend/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "csend";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "matthewdeaves";
+    repo = "csend";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-v0vTdbMquB4xC/8bJ8nlSaRoxUGb0LWiPD344z7ljYA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv build/posix/csend_posix $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Peer-to-peer (P2P) chat application designed to run on both modern POSIX-compliant systems";
+    longDescription = "A peer-to-peer (P2P) chat application designed to run on both modern POSIX-compliant systems (Linux, macOS) and vintage Classic Macintosh computers (System 7.5.3/MacTCP, built with Retro68). Features UDP-based peer discovery and TCP-based text messaging using a simple custom protocol. Includes Docker support for the POSIX version";
+    homepage = "https://github.com/matthewdeaves/csend";
+    # https://github.com/matthewdeaves/csend/issues/44
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "csend_posix";
+    platforms = lib.platforms.unix;
+  };
+})
