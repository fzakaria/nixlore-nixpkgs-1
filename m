From: "glitch" <glitch.g3431@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Append PATH in wrapper script
Date: Mon, 21 Apr 2025 22:08:28 +0000
Message-ID: <400665.patch.4b3686a2c015@nixpkgs.nixlore.dev>
In-Reply-To: <400665@nixpkgs.nixlore.dev>
References: <400665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400665/commits/4b3686a2c015f29d496a1f2d83a0f6330d7421c8
X-GitHub-Login: TheGlitch76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages, like envrc and Doom Emacs, expect to be able to overwrite
exec-path at will.
They typically overwrite it with the value of the PATH plus their
extensions, so adding $out/bin to the PATH as well prevents it from
disappearing from the exec-path.
---
 pkgs/applications/editors/emacs/build-support/wrapper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 7bef6596b62a..3842831a9694 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -169,6 +169,7 @@ runCommand (lib.appendToName "with-packages" emacs).name
             (load "$emacs/share/emacs/site-lisp/site-start"))
           ;; "$out/share/emacs/site-lisp" is added to load-path in wrapper.sh
           ;; "$out/share/emacs/native-lisp" is added to native-comp-eln-load-path in wrapper.sh
+          (setenv "PATH" (concat "$out/bin:" (getenv "PATH"))) ; some packages blindly overwrite exec-path with $PATH
           (add-to-list 'exec-path "$out/bin")
           ${lib.optionalString withTreeSitter ''
             (add-to-list 'treesit-extra-load-path "$out/lib/")
