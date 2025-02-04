From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] emacs: enable strictDeps for elisp packages
Date: Tue, 04 Feb 2025 04:07:45 +0000
Message-ID: <379256.patch.e78debdfa7de@nixpkgs.nixlore.dev>
In-Reply-To: <379256@nixpkgs.nixlore.dev>
References: <379256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379256/commits/e78debdfa7de0edbe97abf84c01b0a097055b3c5
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a step towards the goal[1] of enabling strictDeps by default
in Nixpkgs.

This helps users write better buildInputs/nativeBuildinputs and
checkInputs/nativeCheckInputs.  It also makes the build faster because
it reduces unnecessary runs of hooks added by addEnvHooks.

Previously, emacs was only in nativeBuildInputs.  After strictDeps is
enabled, emacs has to be also in buildInputs to provide a header file
needed[2] by dynamic modules from an elisp package.  Only some elisp
packages contain dynamic modules but we always add emacs to
buildInputs since there is no harm.

[1]: https://github.com/NixOS/nixpkgs/issues/178468
[2]: info "(elisp) Module Initialization"
---
 pkgs/applications/editors/emacs/build-support/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index 282d42d76284..94f791d8f6cd 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -67,7 +67,7 @@ libBuildHelper.extendMkDerivation' stdenv.mkDerivation (
       '';
 
     inherit packageRequires;
-    buildInputs = finalAttrs.packageRequires ++ buildInputs;
+    buildInputs = [ emacs ] ++ finalAttrs.packageRequires ++ buildInputs;
     nativeBuildInputs = [
       emacs
       texinfo
@@ -77,6 +77,8 @@ libBuildHelper.extendMkDerivation' stdenv.mkDerivation (
 
     setupHook = args.setupHook or setupHook;
 
+    strictDeps = args.strictDeps or true;
+
     inherit turnCompilationWarningToError ignoreCompilationError;
 
     meta =
