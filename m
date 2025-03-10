From: "Maria" <tuy_mearly@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balanceofsatoshis: 15.8.15 -> 19.4.10
Date: Mon, 10 Mar 2025 06:20:06 +0000
Message-ID: <388607.patch.b7a0370d54cd@nixpkgs.nixlore.dev>
In-Reply-To: <388607@nixpkgs.nixlore.dev>
References: <388607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388607/commits/b7a0370d54cd7c873696e39dbb61dc56b43ff88a
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balanceofsatoshis/package.nix | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ba/balanceofsatoshis/package.nix b/pkgs/by-name/ba/balanceofsatoshis/package.nix
index 54d611eaec92..c4470b39a29f 100644
--- a/pkgs/by-name/ba/balanceofsatoshis/package.nix
+++ b/pkgs/by-name/ba/balanceofsatoshis/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "balanceofsatoshis";
-  version = "15.8.15";
+  version = "19.4.10";
 
   src = fetchFromGitHub {
     owner = "alexbosworth";
     repo = "balanceofsatoshis";
     rev = "v${version}";
-    hash = "sha256-8GWITeFn7ELUH7bxcNlmQvgperQutBwVUhp2yjeEWrM=";
+    hash = "sha256-WJuxe3k8ZLlkB5SpvE1DSyxQsc5bYEKVsM8tt5vdYOU=";
   };
 
-  npmDepsHash = "sha256-lTXv4pEjrzcOK68RO1K007r7dCbAyc45G8Oy8V3XLts=";
+  npmDepsHash = "sha256-dsWYUCPbiF/L3RcdcaWVn6TnU1/XMy9l7eQgHrBYW4o=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -28,12 +28,14 @@ buildNpmPackage rec {
 
   npmFlags = [ "--ignore-scripts" ];
 
-  postInstall = ''
-    installShellCompletion --cmd bos \
-        --bash <($out/bin/bos completion bash) \
-        --zsh <($out/bin/bos completion zsh) \
-        --fish <($out/bin/bos completion fish)
-  '';
+  # Completion changed since v19
+  # https://github.com/alexbosworth/balanceofsatoshis?tab=readme-ov-file#usage
+  #postInstall = ''
+  #  installShellCompletion --cmd bos \
+  #      --bash <($out/bin/bos completion bash) \
+  #      --zsh <($out/bin/bos completion zsh) \
+  #      --fish <($out/bin/bos completion fish)
+  #'';
 
   meta = {
     changelog = "https://github.com/alexbosworth/balanceofsatoshis/blob/${src.rev}/CHANGELOG.md";
@@ -41,6 +43,6 @@ buildNpmPackage rec {
     homepage = "https://github.com/alexbosworth/balanceofsatoshis";
     license = lib.licenses.mit;
     mainProgram = "bos";
-    maintainers = with lib.maintainers; [ mmilata ];
+    maintainers = with lib.maintainers; [ mmilata mariaa144 ];
   };
 }
