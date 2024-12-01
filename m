From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: fix fhsenv version
Date: Sun, 01 Dec 2024 22:12:36 +0000
Message-ID: <360888.patch.4e87a01cd02a@nixpkgs.nixlore.dev>
In-Reply-To: <360888@nixpkgs.nixlore.dev>
References: <360888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360888/commits/4e87a01cd02a0401914d7d0e59ee5666f1ddc521
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 6a23b4c2aeb5..84b9c5d70103 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -63,7 +63,8 @@ let
   # extension tooling without significant pain.
   fhs = { additionalPkgs ? pkgs: [ ] }: buildFHSEnv {
     # also determines the name of the wrapped command
-    name = executableName;
+    pname = executableName;
+    inherit version;
 
     # additional libraries which are commonly needed for extensions
     targetPkgs = pkgs: (with pkgs; [
