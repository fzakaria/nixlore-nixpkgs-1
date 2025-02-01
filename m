From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.conda: fix hash
Date: Sat, 01 Feb 2025 17:12:21 +0000
Message-ID: <378582.patch.1734a0f6212f@nixpkgs.nixlore.dev>
In-Reply-To: <378582@nixpkgs.nixlore.dev>
References: <378582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378582/commits/1734a0f6212fe419444739925b401b9123c7de46
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/conda/0001-conda_exe.patch | 5 ++---
 pkgs/development/python-modules/conda/default.nix          | 2 +-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/conda/0001-conda_exe.patch b/pkgs/development/python-modules/conda/0001-conda_exe.patch
index 12ea4bc5ab0d..4333da45e0a2 100644
--- a/pkgs/development/python-modules/conda/0001-conda_exe.patch
+++ b/pkgs/development/python-modules/conda/0001-conda_exe.patch
@@ -9,7 +9,7 @@
 
      @property
      @deprecated(
-@@ -787,28 +787,17 @@
+@@ -787,27 +787,17 @@
          The vars can refer to each other if necessary since the dict is ordered.
          None means unset it.
          """
@@ -25,12 +25,11 @@
 -                "CONDA_PYTHON_EXE": sys.executable,
 -            }
 -        else:
--            bin_dir = "Scripts" if on_win else "bin"
 -            exe = "conda.exe" if on_win else "conda"
 -            # I was going to use None to indicate a variable to unset, but that gets tricky with
 -            # error-on-undefined.
 -            return {
--                "CONDA_EXE": os.path.join(sys.prefix, bin_dir, exe),
+-                "CONDA_EXE": os.path.join(sys.prefix, BIN_DIRECTORY, exe),
 -                "_CE_M": "",
 -                "_CE_CONDA": "",
 -                "CONDA_PYTHON_EXE": sys.executable,
diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
index 7de7e1477687..aa191d571fe1 100644
--- a/pkgs/development/python-modules/conda/default.nix
+++ b/pkgs/development/python-modules/conda/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "conda";
     repo = "conda";
     tag = version;
-    hash = "sha256-JyAdGVddxUaFWWgReQxMeGI//mvKJUdxEFv6G0A9z3U=";
+    hash = "sha256-dFj9ob9RRmeaaVDJeDOVLe06fBkCGEWhavLFKytJ8Mo=";
   };
 
   build-system = [
