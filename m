From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nanobind: disable leak detection in test suite
Date: Mon, 20 Jan 2025 01:43:48 +0000
Message-ID: <375214.patch.ba0fc3ffd678@nixpkgs.nixlore.dev>
In-Reply-To: <375214@nixpkgs.nixlore.dev>
References: <375214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375214/commits/ba0fc3ffd678cf63fb55ead0de498667bb893879
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jaxlib is leaking objects, and it makes the test suite for nanobind
abort. As per the owner of the nanobind repo, the issue is "benign".

See: https://github.com/wjakob/nanobind/issues/578
---
 pkgs/development/python-modules/nanobind/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index 8255cd578439..4e3b84829726 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -49,6 +49,12 @@ buildPythonPackage rec {
 
   dontUseCmakeBuildDir = true;
 
+  # jaxlib is leaking, see: https://github.com/wjakob/nanobind/issues/578
+  postPatch = ''
+    substituteInPlace tests/CMakeLists.txt --replace-fail \
+      "add_definitions(-DNB_ABORT_ON_LEAK)" ""
+  '';
+
   preCheck = ''
     # TODO: added 2.2.0, re-enable on next bump
     # https://github.com/wjakob/nanobind/issues/754
