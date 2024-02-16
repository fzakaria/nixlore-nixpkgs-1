From: "hashelq" <105644136+hashelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add better-bencode python module
Date: Fri, 16 Feb 2024 06:54:54 +0000
Message-ID: <289226.patch.65a290afeda4@nixpkgs.nixlore.dev>
In-Reply-To: <289226@nixpkgs.nixlore.dev>
References: <289226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289226/commits/65a290afeda47df60f9cdf4854dfc5d9e3bb0097
X-GitHub-Login: hashelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/better-bencode/default.nix | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/better-bencode/default.nix

diff --git a/pkgs/development/python-modules/better-bencode/default.nix b/pkgs/development/python-modules/better-bencode/default.nix
new file mode 100644
index 000000000000..238f9b44efcd
--- /dev/null
+++ b/pkgs/development/python-modules/better-bencode/default.nix
@@ -0,0 +1,21 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+}: python3Packages.buildPythonPackage {
+  pname = "better-bencode";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "kosqx";
+    repo = "better-bencode";
+    rev = "1dfafe7624c4e33491ea9a777beb45770fccdb2f";
+    hash = "sha256-oPQeCqAyRELv0EJ1lyBMRNMLaIl82Z8TC8XkI2WNqSI=";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Fast, standard compliant Bencode serialization ";
+    homepage = "https://github.com/kosqx/better-bencode";
+  };
+}
