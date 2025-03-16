From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patool: Fix shell completion
Date: Sun, 16 Mar 2025 16:02:36 +0000
Message-ID: <390420.patch.e3488d0458aa@nixpkgs.nixlore.dev>
In-Reply-To: <390420@nixpkgs.nixlore.dev>
References: <390420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390420/commits/e3488d0458aa555434a10fd8b732545ef97ffc03
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #334457
---
 pkgs/development/python-modules/patool/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
index b42c95661b57..8e868ce3ac2c 100644
--- a/pkgs/development/python-modules/patool/default.nix
+++ b/pkgs/development/python-modules/patool/default.nix
@@ -1,8 +1,10 @@
 {
+  argcomplete,
   lib,
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  installShellFiles,
   pytestCheckHook,
   p7zip,
   cabextract,
@@ -59,6 +61,17 @@ buildPythonPackage rec {
       --replace "path = None" 'path = os.environ["PATH"] + ":${lib.makeBinPath compression-utilities}"'
   '';
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd patool \
+      --bash <(${argcomplete}/bin/register-python-argcomplete -s bash $out/bin/patool) \
+      --fish <(${argcomplete}/bin/register-python-argcomplete -s fish $out/bin/patool) \
+      --zsh <(${argcomplete}/bin/register-python-argcomplete -s zsh $out/bin/patool)
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ] ++ compression-utilities;
 
   disabledTests = [
