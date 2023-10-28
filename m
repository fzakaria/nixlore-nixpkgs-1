From: "jakuzure" <shin@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] subs2cia: init at 0.4.2
Date: Sat, 28 Oct 2023 12:27:38 +0000
Message-ID: <263958.patch.d2b5f5444b99@nixpkgs.nixlore.dev>
In-Reply-To: <263958@nixpkgs.nixlore.dev>
References: <263958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263958/commits/d2b5f5444b99db2d60226b7fb0f0bfe7d8ab9f8c
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/subs2cia/default.nix | 35 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/video/subs2cia/default.nix

diff --git a/pkgs/applications/video/subs2cia/default.nix b/pkgs/applications/video/subs2cia/default.nix
new file mode 100644
index 000000000000..1739ecdd595c
--- /dev/null
+++ b/pkgs/applications/video/subs2cia/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "subs2cia ";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "dxing97";
+    repo = "subs2cia";
+    rev = "subs2cia-${version}";
+    hash = "sha256-GSp1aNZ9rz5f18HnnM0Q5reg2ZMEPrZ8Z3qyUQlYQs0=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    ffmpeg-python
+    pycountry
+    pysubs2
+    setuptools
+    tqdm
+    pandas
+    gevent
+    colorlog
+  ];
+
+  meta = with lib; {
+    description =
+      "Extract subtitled dialogue from audiovisual media for use in language acquisition";
+    homepage = "https://github.com/dxing97/subs2cia";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jakuzure ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a5dde7985f2..ee40973e14c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25133,6 +25133,8 @@ with pkgs;
 
   subdl = callPackage ../applications/video/subdl { };
 
+  subs2cia = callPackage ../applications/video/subs2cia { };
+
   subtitleedit = callPackage ../applications/video/subtitleedit { };
 
   subtitleeditor = callPackage ../applications/video/subtitleeditor { };
