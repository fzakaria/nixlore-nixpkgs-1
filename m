From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: relax dulwich dependency
Date: Sun, 28 Apr 2024 14:06:03 +0000
Message-ID: <307476.patch.cd1c258b0bb8@nixpkgs.nixlore.dev>
In-Reply-To: <307476@nixpkgs.nixlore.dev>
References: <307476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307476/commits/cd1c258b0bb88e649a065fc68e79628a8f692539
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/poetry/unwrapped.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
index 5e2cc63644ab..55084e7189fc 100644
--- a/pkgs/tools/package-management/poetry/unwrapped.nix
+++ b/pkgs/tools/package-management/poetry/unwrapped.nix
@@ -34,6 +34,7 @@
 , pytest-mock
 , pytest-xdist
 , darwin
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -52,6 +53,11 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     installShellFiles
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "dulwich"
   ];
 
   propagatedBuildInputs = [
