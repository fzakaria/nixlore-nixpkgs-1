From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.vaderSentiment: init at 3.3.2
Date: Sun, 29 Oct 2023 22:59:22 +0000
Message-ID: <264254.patch.580b077fbf98@nixpkgs.nixlore.dev>
In-Reply-To: <264254@nixpkgs.nixlore.dev>
References: <264254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264254/commits/580b077fbf9841f2dd431493edf6dc02ea178a61
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vaderSentiment/default.nix | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/vaderSentiment/default.nix

diff --git a/pkgs/development/python-modules/vaderSentiment/default.nix b/pkgs/development/python-modules/vaderSentiment/default.nix
new file mode 100644
index 000000000000..cd6d4d516ad9
--- /dev/null
+++ b/pkgs/development/python-modules/vaderSentiment/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "vaderSentiment";
+  version = "3.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-XXwG4Cf8i5kjjtsNU9lwz5cGbvl2VACYkLg3A4SWMvk=";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  pythonImportsCheck = [ "vaderSentiment" ];
+
+  meta = {
+    homepage = "https://github.com/cjhutto/vaderSentiment";
+    description = "A lexicon and rule-based sentiment analysis tool";
+    longDescription = ''
+      VADER (Valence Aware Dictionary and sEntiment Reasoner) is a lexicon and
+      rule-based sentiment analysis tool that is specifically attuned to sentiments
+      expressed in social media, and works well on texts from other domains
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 774ffab03a2f..25cad44888cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15264,6 +15264,8 @@ self: super: with self; {
 
   vaa = callPackage ../development/python-modules/vaa { };
 
+  vaderSentiment = callPackage ../development/python-modules/vaderSentiment { };
+
   validate-email = callPackage ../development/python-modules/validate-email { };
 
   validators = callPackage ../development/python-modules/validators { };
