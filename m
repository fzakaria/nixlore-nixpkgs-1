From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-functions-core-tools: set version number
Date: Tue, 07 May 2024 00:07:42 +0000
Message-ID: <309669.patch.82f99559d2ff@nixpkgs.nixlore.dev>
In-Reply-To: <309669@nixpkgs.nixlore.dev>
References: <309669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309669/commits/82f99559d2ff4c16ab8f1e6374f682a3503a7bc7
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch number of the version is read from a custom build property
instead of using the regular assembly versioning information that the
.NET build toolchain passes down.

Without this change, the func tool will always report itself as version
4.0.1.
---
 .../development/tools/azure-functions-core-tools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
index 288bcecd3b8d..c5dc910e01a0 100644
--- a/pkgs/development/tools/azure-functions-core-tools/default.nix
+++ b/pkgs/development/tools/azure-functions-core-tools/default.nix
@@ -35,6 +35,11 @@ buildDotnetModule rec {
       --replace "CheckExitCode(\"/bin/bash" "CheckExitCode(\"${stdenv.shell}"
   '';
 
+  dotnetBuildFlags = [
+    "-p:BuildNumber=${lib.versions.patch version}"
+    "-p:CommitHash=${src.rev}"
+  ];
+
   postInstall = ''
     mkdir -p $out/bin
     ln -s ${gozip}/bin/gozip $out/bin/gozip
