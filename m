From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] emacs.pkgs.debbugs: fix build for 0.44
Date: Sat, 15 Mar 2025 15:01:24 +0000
Message-ID: <390155.patch.2752f0546be3@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/2752f0546be337cd41ba8c241f3480413211bbd8
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4121766
---
 .../emacs/elisp-packages/elpa-common-overrides.nix    | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index cc8c4e1caa21..2292d1776945 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -85,6 +85,17 @@ in
   # fixed in https://git.savannah.gnu.org/cgit/emacs/elpa.git/commit/?h=externals/dbus-codegen&id=cfc46758c6252a602eea3dbc179f8094ea2a1a85
   dbus-codegen = ignoreCompilationErrorIfOlder super.dbus-codegen "0.1.0.20201127.221326"; # elisp error
 
+  debbugs = super.debbugs.overrideAttrs (old: {
+    preInstall =
+      old.preInstall or ""
+      + "\n"
+      + ''
+        tmp_src_dir=$(mktemp -d)
+        tar --extract --verbose --file $src --directory $tmp_src_dir --strip-components 1
+        EMACSLOADPATH=$tmp_src_dir/test:$EMACSLOADPATH
+      '';
+  });
+
   ebdb = super.ebdb.overrideAttrs (
     finalAttrs: previousAttrs:
     let
