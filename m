From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3Packages.pytest-xdist: use pytestFlags
Date: Tue, 08 Oct 2024 00:22:05 +0000
Message-ID: <347194.patch.24729aa86386@nixpkgs.nixlore.dev>
In-Reply-To: <347194@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194/commits/24729aa86386111b5af7e34f70f2f414c0411058
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-xdist/default.nix   | 2 +-
 pkgs/development/python-modules/pytest-xdist/setup-hook.sh | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
index 972d0bdf23c7..5660820d969c 100644
--- a/pkgs/development/python-modules/pytest-xdist/default.nix
+++ b/pkgs/development/python-modules/pytest-xdist/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
 
   # pytest can already use xdist at this point
   preCheck = ''
-    appendToVar pytestFlagsArray "--numprocesses=$NIX_BUILD_CORES"
+    appendToVar pytestFlags "--numprocesses=$NIX_BUILD_CORES"
   '';
 
   # access file system
diff --git a/pkgs/development/python-modules/pytest-xdist/setup-hook.sh b/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
index 8600ce998acc..30f8af1ba181 100644
--- a/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
+++ b/pkgs/development/python-modules/pytest-xdist/setup-hook.sh
@@ -1,7 +1,5 @@
 pytestXdistHook() {
-    pytestFlagsArray+=(
-        "--numprocesses=$NIX_BUILD_CORES"
-    )
+    appendToVar pytestFlags "--numprocesses=$NIX_BUILD_CORES"
 }
 
 if [ -z "${dontUsePytestXdist-}" ] && [ -z "${dontUsePytestCheck-}" ]; then
