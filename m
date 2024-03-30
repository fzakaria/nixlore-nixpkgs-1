From: "Nils" <nils@neuralink.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: prevent propagating inputs
Date: Sat, 30 Mar 2024 07:51:05 +0000
Message-ID: <300186.patch.a44b0f635ebe@nixpkgs.nixlore.dev>
In-Reply-To: <300186@nixpkgs.nixlore.dev>
References: <300186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300186/commits/a44b0f635ebe4eeaee497edcad816ae5eb432710
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents awscli2 from polluting the environment when using nix-shell
---
 pkgs/by-name/aw/awscli2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index e24c5e30c75b..0a9958e92d2f 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -141,6 +141,12 @@ py.pkgs.buildPythonApplication rec {
     export HOME=$(mktemp -d)
   '';
 
+  # Propagating dependencies leaks them through $PYTHONPATH which causes issues
+  # when used in nix-shell.
+  postFixup = ''
+    rm $out/nix-support/propagated-build-inputs
+  '';
+
   pytestFlagsArray = [
     "-Wignore::DeprecationWarning"
   ];
