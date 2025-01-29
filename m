From: "Diogo Correia" <dv_correia@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] copywrite: add `passthru.updateScript`
Date: Wed, 29 Jan 2025 00:19:37 +0000
Message-ID: <377649.patch.aacba94b741f@nixpkgs.nixlore.dev>
In-Reply-To: <377649@nixpkgs.nixlore.dev>
References: <377649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377649/commits/aacba94b741f54190d187168495bcba8fb44c89a
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copywrite/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
index 125e3dcedc50..a65b69e707c1 100644
--- a/pkgs/by-name/co/copywrite/package.nix
+++ b/pkgs/by-name/co/copywrite/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
+  writeScript,
 }:
 
 let
@@ -44,6 +45,22 @@ buildGoModule rec {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  passthru.updateScript = writeScript "update-copywrite" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq nix-update
+
+    set -eu -o pipefail
+
+    gh_metadata="$(curl -sS https://api.github.com/repos/hashicorp/copywrite/tags)"
+    version="$(echo "$gh_metadata" | jq -r '.[] | .name' | sort --version-sort | tail -1)"
+    commit_hash="$(echo "$gh_metadata" | jq -r --arg ver "$version" '.[] | select(.name == $ver).commit.sha')"
+
+    filename="$(nix-instantiate --eval -E "with import ./. {}; (builtins.unsafeGetAttrPos \"version\" copywrite).file" | tr -d '"')"
+    sed -i "s/commitHash = \"[^\"]*\"/commitHash = \"$commit_hash\"/" $filename
+
+    nix-update copywrite
+  '';
+
   meta = {
     description = "Automate copyright headers and license files at scale";
     mainProgram = "copywrite";
