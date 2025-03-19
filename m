From: "mcpar-land" <john@mcpar.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-who: init at 0.6
Date: Wed, 19 Mar 2025 17:31:16 +0000
Message-ID: <391330.patch.3f3be8e735ca@nixpkgs.nixlore.dev>
In-Reply-To: <391330@nixpkgs.nixlore.dev>
References: <391330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391330/commits/3f3be8e735ca044f1c39ff1efc9015c9ca146355
X-GitHub-Login: mcpar-land
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

h

reformat
---
 pkgs/by-name/gi/git-who/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-who/package.nix

diff --git a/pkgs/by-name/gi/git-who/package.nix b/pkgs/by-name/gi/git-who/package.nix
new file mode 100644
index 000000000000..5c6b63157ce8
--- /dev/null
+++ b/pkgs/by-name/gi/git-who/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+buildGoModule rec {
+  pname = "git-who";
+  version = "0.6";
+
+  src = fetchFromGitHub {
+    owner = "sinclairtarget";
+    repo = "git-who";
+    rev = "v${version}";
+    hash = "sha256-/MCvFmZNEVnSrSezTiwH3uWPbh/a7mVxmKduc63E3LA=";
+  };
+
+  vendorHash = "sha256-VdQw0mBCALeQfPMjQ4tp3DcLAzmHvW139/COIXSRT0s=";
+  # some automated tests require submodule to clone and will fail.
+  # see project readme
+  doCheck = false;
+
+  meta = {
+    description = "Git blame for file trees";
+    homepage = "https://github.com/sinclairtarget/git-who";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mcparland ];
+  };
+}
