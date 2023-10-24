From: "Ilya V. Schurov" <ilya@schurov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.combinadics: init at 0.0.3
Date: Tue, 24 Oct 2023 13:28:25 +0000
Message-ID: <263140.patch.d92b881ef318@nixpkgs.nixlore.dev>
In-Reply-To: <263140@nixpkgs.nixlore.dev>
References: <263140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263140/commits/d92b881ef3182aab1acd3dc7dfde46a85f78f798
X-GitHub-Login: ischurov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/combinadics/default.nix    | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/combinadics/default.nix

diff --git a/pkgs/development/python-modules/combinadics/default.nix b/pkgs/development/python-modules/combinadics/default.nix
new file mode 100644
index 000000000000..3603f932bd4d
--- /dev/null
+++ b/pkgs/development/python-modules/combinadics/default.nix
@@ -0,0 +1,20 @@
+{lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+	pname = "combinadics";
+	version = "0.0.3";
+	src = fetchPypi {
+		inherit pname version;
+		sha256 = "sha256-CFbtDgcbrFKEYknegVRSUZbc+jS0OCGN53ZYBAUAFD4=";
+	};
+	doCheck = false;
+	meta = with lib; {
+	    homepage = "https://github.com/neoglez/combinadics";
+	    description = "Combinatorial system of degree k ranking and unranking";
+	    license = licenses.mit;
+	    maintainers = with maintainers; [ ];
+	};
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60dd73c24a54..1c2ae49f5ff5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1854,6 +1854,8 @@ self: super: with self; {
     inherit (pkgs) secp256k1;
   };
 
+  combinadics = callPackage ../development/python-modules/combinadics { };
+
   comicon = callPackage ../development/python-modules/comicon { };
 
   command_runner = callPackage ../development/python-modules/command_runner { };
