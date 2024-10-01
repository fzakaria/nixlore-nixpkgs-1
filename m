From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tatl: init at 1.0
Date: Tue, 01 Oct 2024 06:03:35 +0000
Message-ID: <345648.patch.92cf95af709e@nixpkgs.nixlore.dev>
In-Reply-To: <345648@nixpkgs.nixlore.dev>
References: <345648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345648/commits/92cf95af709ee88f4f4635dbf8027b16c367981e
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tatl/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ta/tatl/package.nix

diff --git a/pkgs/by-name/ta/tatl/package.nix b/pkgs/by-name/ta/tatl/package.nix
new file mode 100644
index 000000000000..c4e1baa0c3f7
--- /dev/null
+++ b/pkgs/by-name/ta/tatl/package.nix
@@ -0,0 +1,29 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  ocamlPackages,
+}:
+
+ocamlPackages.buildDunePackage rec {
+  duneVersion = "3";
+  pname = "tatl";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "theoremprover-museum";
+    repo = "TATL";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-leP02141kZSUmCDXOfV0TsEn+OQ6WoyM7+9NutLX1qk=";
+  };
+
+  nativeBuildInputs = [ ocamlPackages.menhir ];
+  propagatedBuildInputs = [ ocamlPackages.ocamlgraph ];
+
+  meta = {
+    description = "Implementation of a tableau-based decision procedure for the full Alternating-time Temporal Logic (ATL*)";
+    homepage = "https://atila.ibisc.univ-evry.fr/tableau_ATL_star/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.mgttlinger ];
+  };
+}
