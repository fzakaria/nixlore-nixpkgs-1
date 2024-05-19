From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pythonocc-core: 7.6.2 -> 7.8.1
Date: Sun, 19 May 2024 18:25:25 +0000
Message-ID: <312960.patch.987334515bea@nixpkgs.nixlore.dev>
In-Reply-To: <312960@nixpkgs.nixlore.dev>
References: <312960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312960/commits/987334515bea90dc6518b4b3db925f1246bf9807
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pythonocc-core/default.nix         | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
index cedf05029c9c..c068bc3bbfdf 100644
--- a/pkgs/development/python-modules/pythonocc-core/default.nix
+++ b/pkgs/development/python-modules/pythonocc-core/default.nix
@@ -19,13 +19,18 @@
 
 stdenv.mkDerivation rec {
   pname = "pythonocc-core";
-  version = "7.6.2";
+  # opencascade-occt was already updated to 7.8.1, and
+  # pythonocc-core should sync to that version, but
+  # pythonocc-core is not yet available, so we rely on
+  # a development snapshot until that is out:
+  version = "7.8.1-snapshot";
 
   src = fetchFromGitHub {
     owner = "tpaviot";
     repo = "pythonocc-core";
-    rev = "refs/tags/${version}";
-    hash = "sha256-45pqPQ07KYlpFwJSAYVHbzuqDQTbAvPpxReal52DCzU=";
+    #rev = "refs/tags/${version}";
+    rev = "53b7e9dfa409a9673a40a48b57fcdaa6f08d1cb5";
+    hash = "sha256-fJt77lh1LeXypa3rGUM3jsi5uyupYfpHu2qbCbCsQD0=";
   };
 
   postPatch = ''
