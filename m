From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmfdec: init at unstable
Date: Mon, 07 Jul 2025 02:45:58 +0000
Message-ID: <423079.patch.fc9b8fb8db92@nixpkgs.nixlore.dev>
In-Reply-To: <423079@nixpkgs.nixlore.dev>
References: <423079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423079/commits/fc9b8fb8db925c98fc563ed7985d996a5d60570f
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
Signed-off-by: Nicholas Sielicki <opensource@nslick.com>
---
 pkgs/by-name/bm/bmfdec/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/bm/bmfdec/package.nix

diff --git a/pkgs/by-name/bm/bmfdec/package.nix b/pkgs/by-name/bm/bmfdec/package.nix
new file mode 100644
index 000000000000..41fc17106d0e
--- /dev/null
+++ b/pkgs/by-name/bm/bmfdec/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  gnumake,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "bmfdec";
+  version = "0-unstable-2023-04-16";
+
+  src = fetchFromGitHub {
+    owner = "pali";
+    repo = "bmfdec";
+    rev = "c7b72f6ece126a8f686d66402009a14cb032a769";
+    hash = "sha256-6qQS6SpLiRzCt02RyGYZUDjt/CNp8DoCH/RG89GX/dE=";
+  };
+
+  installPhase = ''
+    find . \
+      -type f -executable \
+      -exec install -D {} $out/bin/{} \;
+  '';
+
+  meta = {
+    description = "Decompile binary MOF file (BMF) from WMI buffer";
+    homepage = "https://github.com/pali/bmfdec";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ sielicki ];
+    mainProgram = "bmfdec";
+  };
+}
