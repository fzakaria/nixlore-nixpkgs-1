From: "Preston Hager" <preston@hagerfamily.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lintrunner: Updated source to upstream repository
Date: Mon, 27 Jan 2025 20:52:21 +0000
Message-ID: <377405.patch.4a680f30b12e@nixpkgs.nixlore.dev>
In-Reply-To: <377405@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405/commits/4a680f30b12ea3f487343e504b31158e5917234a
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lintrunner/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
index 62d2f1fb04e2..9e1f53ce1b36 100644
--- a/pkgs/by-name/li/lintrunner/package.nix
+++ b/pkgs/by-name/li/lintrunner/package.nix
@@ -12,14 +12,11 @@ python3Packages.buildPythonApplication rec {
   version = "0.12.7";
   pyproject = true;
 
-  # NOTE: there is a PR open on the upstream repository for the Cargo.lock file.
-  # After that is merged we can change the owner and rev to the upstream
-  # repository instead of a fork.
   src = fetchFromGitHub {
-    owner = "PrestonHager";
+    owner = "suo";
     repo = "lintrunner";
-    tag = "v${version}";
-    hash = "sha256-CYSNEDT9RO7bnVW8zcDDJOva4GOKGMNs1CcU//IbBrc=";
+    rev = "main";
+    hash = "sha256-/kNySvqCwfWPRITJEZ+8akQa+ZW7gfo2aOGDyvsRs9E=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
