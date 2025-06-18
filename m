From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.dask-jobqueue: enable fixVersioneerSourcesHook
Date: Wed, 18 Jun 2025 13:55:28 +0000
Message-ID: <417859.patch.cf592a6a0553@nixpkgs.nixlore.dev>
In-Reply-To: <417859@nixpkgs.nixlore.dev>
References: <417859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417859/commits/cf592a6a05537315c6cce86755f0886dc9bd66b1
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-jobqueue/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dask-jobqueue/default.nix b/pkgs/development/python-modules/dask-jobqueue/default.nix
index db3e8a4876b3..3efe7bf02a06 100644
--- a/pkgs/development/python-modules/dask-jobqueue/default.nix
+++ b/pkgs/development/python-modules/dask-jobqueue/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fixVersioneerSourcesHook,
 
   # build-system
   setuptools,
@@ -27,6 +28,7 @@ buildPythonPackage rec {
     repo = "dask-jobqueue";
     tag = version;
     hash = "sha256-YujfhjOJzl4xsjjsyrQkEu/CBR04RwJ79c1iSTcMIgw=";
+    nativeBuildInputs = [ fixVersioneerSourcesHook ];
   };
 
   build-system = [ setuptools ];
