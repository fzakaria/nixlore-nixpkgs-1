From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.warc3-wet: init at 0.2.3
Date: Sun, 10 Dec 2023 12:05:43 +0000
Message-ID: <273333.patch.177603c6e785@nixpkgs.nixlore.dev>
In-Reply-To: <273333@nixpkgs.nixlore.dev>
References: <273333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273333/commits/177603c6e7856a213814406e71a1440cf624e6ec
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warc3-wet/default.nix      | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/warc3-wet/default.nix

diff --git a/pkgs/development/python-modules/warc3-wet/default.nix b/pkgs/development/python-modules/warc3-wet/default.nix
new file mode 100644
index 000000000000..2eb309256d7c
--- /dev/null
+++ b/pkgs/development/python-modules/warc3-wet/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+}:
+
+buildPythonPackage rec {
+  pname = "warc3-wet";
+  version = "0.2.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-1Dck83Ltu8eZC5w4Skk/tggYx8muYp2Owxwpy7zNAbk=";
+  };
+
+  postPatch = ''
+    substituteInPlace warc/utils.py \
+      --replace "from collections import" "from collections.abc import"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Willian-Zhang/warc3";
+    license = licenses.gpl2;
+    description = "Python library to work with ARC and WARC files";
+    maintainers = [ maintainers.gm6k ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a33be73fdec2..f8b506d3e594 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15758,6 +15758,8 @@ self: super: with self; {
 
   warcio = callPackage ../development/python-modules/warcio { };
 
+  warc3-wet = callPackage ../development/python-modules/warc3-wet { };
+
   ward = callPackage ../development/python-modules/ward { };
 
   warlock = callPackage ../development/python-modules/warlock { };
