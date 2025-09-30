From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tomlq:_0.1.6_=E2=86=92_0.2.2?=
Date: Tue, 30 Sep 2025 23:33:25 +0000
Message-ID: <390198.c3354119850@nixpkgs.nixlore.dev>
In-Reply-To: <390198@nixpkgs.nixlore.dev>
References: <390198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390198#issuecomment-3354119850
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by [line 29 of `pkgs/development/python-modules/flaxlib/default.nix`](https://github.com/NixOS/nixpkgs/blob/e3b563451cfa9568ad54750b552c49fc41f682ec/pkgs/development/python-modules/flaxlib/default.nix#L29). This fix seems to work:
```patch
From 8377d941f0f075987dc1b31703515268baa38011 Mon Sep 17 00:00:00 2001
From: Michael Daniels <mdaniels5757@gmail.com>
Date: Tue, 30 Sep 2025 19:32:02 -0400
Subject: [PATCH] python3Packages.flaxlib: fix for tomlq version bump

---
 pkgs/development/python-modules/flaxlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
index 2848c216f956..b9bf868d13b1 100644
--- a/pkgs/development/python-modules/flaxlib/default.nix
+++ b/pkgs/development/python-modules/flaxlib/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {

   postPatch = ''
     expected_version="$version"
-    actual_version=$(${lib.getExe tomlq} --file pyproject.toml "project.version")
+    actual_version=$(${lib.getExe tomlq} --raw --file pyproject.toml "project.version")

     if [ "$actual_version" != "$expected_version" ]; then
       echo -e "\n\tERROR:"
--
2.50.1
```
