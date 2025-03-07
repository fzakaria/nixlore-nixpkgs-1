From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: Update breaks packages
Date: Fri, 07 Mar 2025 17:36:36 +0000
Message-ID: <387970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387970
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Since the recent update of Emacs version 30.1 rebuilding on my NixOS system fails.

My configuration for Emacs is here:
https://git.2li.ch/Nebucatnetzer/nixos/src/commit/cb80c116464903e3738cd6460ab2d3fd61db954b/home-manager/modules/programs/emacs/default.nix#L61

My suspicion is that the corfu version in 24.11 doesn't know about Emacs 30.1 and therefore fails.
Could it be that the default `emacs` package got updated to Emacs 30.1?
If I switch corfu to unstable other packages fail as well like `emacs-epl` (don't know that that is).

### Steps to reproduce

This should probably be enough.
```
programs.emacs = {
      enable = true;
      package = pkgs.emacs;
      extraPackages = epkgs: [
        epkgs.corfu
      ]
}
```
### Expected behaviour

No build errors

### Screenshots

_No response_

### Relevant log output
```console
nix log /nix/store/r5h9s68r0h499mb2vb56nwlp611gi2n3-emacs-corfu-20241014.915.drv

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/wxfik9j6vkzjsbbwdjfyrnqqnmjpg3xl-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/build /build/source

Error: error ("Can't read whole string")
  error("Can't read whole string")
  package-read-from-string("((emacs \"28.1\") (compat \"30\"))")
  lm-package-requires()
  (cond ((fboundp 'lm-package-requires) (lm-package-requires)) ((fboundp 'package--prepare-dependencies) (let* ((require-lines (and t (lm-header-multiline "package-requires")))) (if require-lines (progn (package--prepare-dependencies (package-read-from-string (string-join require-lines " "))))))))
  (package-desc-from-define name version (or (save-excursion (goto-char (point-min)) (and (re-search-forward "^;;; [^ ]*\\.el ---[ \11]*\\(.*?\\)[ \11]*\\(-\\*-.*-\\*-[ \11]*\\)?$" nil t) (match-string-no-properties 1))) "No description available.") (cond ((fboundp 'lm-package-requires) (lm-package-requires)) ((fboundp 'package--pre>
  (progn (insert-file-contents file) (setq maintainers (if (fboundp 'lm-maintainers) (lm-maintainers) (with-no-warnings (let* ((maintainer (and t (lm-maintainer)))) (if maintainer (progn (list maintainer))))))) (package-desc-from-define name version (or (save-excursion (goto-char (point-min)) (and (re-search-forward "^;;; [^ ]*\\.el>
  (unwind-protect (progn (insert-file-contents file) (setq maintainers (if (fboundp 'lm-maintainers) (lm-maintainers) (with-no-warnings (let* ((maintainer (and t (lm-maintainer)))) (if maintainer (progn (list maintainer))))))) (package-desc-from-define name version (or (save-excursion (goto-char (point-min)) (and (re-search-forward >
  (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (insert-file-contents file) (setq maintainers (if (fboundp 'lm-maintainers) (lm-maintainers) (with-no-warnings (let* ((maintainer (and t (lm-maintainer)))) (if maintainer (progn (list maintainer))))))) (package-desc-from-define name version (or (save-excursion (g>
  (let ((temp-buffer (generate-new-buffer " *temp*" t))) (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (insert-file-contents file) (setq maintainers (if (fboundp 'lm-maintainers) (lm-maintainers) (with-no-warnings (let* ((maintainer (and t (lm-maintainer)))) (if maintainer (progn (list maintainer))))))) (packa>
  (and (file-exists-p file) (let ((temp-buffer (generate-new-buffer " *temp*" t))) (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (insert-file-contents file) (setq maintainers (if (fboundp 'lm-maintainers) (lm-maintainers) (with-no-warnings (let* ((maintainer (and t (lm-maintainer)))) (if maintainer (progn (lis>
  (let* ((name (eieio-oref rcp 'name)) (version (eieio-oref rcp 'version)) (commit (eieio-oref rcp 'commit)) (file (concat name ".el")) (file (or (car (rassoc file files)) file)) (maintainers nil)) (and (file-exists-p file) (let ((temp-buffer (generate-new-buffer " *temp*" t))) (save-current-buffer (set-buffer temp-buffer) (unwind-p>
  package-build--desc-from-library(#<package-github-recipe package-github-recipe-5106d8> (("corfu.el" . "corfu.el") ("extensions/corfu-echo.el" . "corfu-echo.el") ("extensions/corfu-history.el" . "corfu-history.el") ("extensions/corfu-indexed.el" . "corfu-indexed.el") ("extensions/corfu-info.el" . "corfu-info.el") ("extensions/corfu>
  (or (package-build--desc-from-package rcp files) (package-build--desc-from-library rcp files 'tar) (package-build--error name "%s[-pkg].el matching package name is missing" name))
  (let* ((target (expand-file-name (concat name "-" version) tmp-dir)) (desc (or (package-build--desc-from-package rcp files) (package-build--desc-from-library rcp files 'tar) (package-build--error name "%s[-pkg].el matching package name is missing" name)))) (package-build--copy-package-files files target) (package-build--write-pkg->
  (unwind-protect (let* ((target (expand-file-name (concat name "-" version) tmp-dir)) (desc (or (package-build--desc-from-package rcp files) (package-build--desc-from-library rcp files 'tar) (package-build--error name "%s[-pkg].el matching package name is missing" name)))) (package-build--copy-package-files files target) (package-b>
  (let* ((name (eieio-oref rcp 'name)) (version (eieio-oref rcp 'version)) (tmp-dir (file-name-as-directory (make-temp-file name t)))) (unwind-protect (let* ((target (expand-file-name (concat name "-" version) tmp-dir)) (desc (or (package-build--desc-from-package rcp files) (package-build--desc-from-library rcp files 'tar) (package->
  package-build--build-multi-file-package(#<package-github-recipe package-github-recipe-5106d8> (("corfu.el" . "corfu.el") ("extensions/corfu-echo.el" . "corfu-echo.el") ("extensions/corfu-history.el" . "corfu-history.el") ("extensions/corfu-indexed.el" . "corfu-indexed.el") ("extensions/corfu-info.el" . "corfu-info.el") ("extension>
  (if (> (length files) 1) (package-build--build-multi-file-package rcp files) (package-build--build-single-file-package rcp files))
  (let ((files (package-build-expand-files-spec rcp t))) (if files nil (error "Unable to find files matching recipe patterns")) (if (> (length files) 1) (package-build--build-multi-file-package rcp files) (package-build--build-single-file-package rcp files)))
  (let* ((default-directory (package-recipe--working-tree rcp))) (let ((files (package-build-expand-files-spec rcp t))) (if files nil (error "Unable to find files matching recipe patterns")) (if (> (length files) 1) (package-build--build-multi-file-package rcp files) (package-build--build-single-file-package rcp files))))
  melpa2nix-build-package-1(#<package-github-recipe package-github-recipe-5106d8>)
  (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eieio-oset v 'version version)) (melpa2nix-build-package-1 recipe))
  (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eieio-oset v 'version version)) (melpa2nix-build-package-1 recipe)))
  (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eieio-oset v 'version version)) (melpa2nix-build-package-1 recipe))))
  (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eieio-oset v 'version version)) (melpa2nix-build-package-1 recipe)))))
  (if (consp x121) (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eieio-oset v 'version version)) (melpa2nix-build-package-1 recipe))))))
  (let* ((x120 (car-safe x119)) (x121 (cdr-safe x119))) (if (consp x121) (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eieio-oset v 'version >
  (if (consp x119) (let* ((x120 (car-safe x119)) (x121 (cdr-safe x119))) (if (consp x121) (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eieio>
  (let* ((x118 (car-safe command-line-args-left)) (x119 (cdr-safe command-line-args-left))) (if (consp x119) (let* ((x120 (car-safe x119)) (x121 (cdr-safe x119))) (if (consp x121) (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-loo>
  (if (consp command-line-args-left) (let* ((x118 (car-safe command-line-args-left)) (x119 (cdr-safe command-line-args-left))) (if (consp x119) (let* ((x120 (car-safe x119)) (x121 (cdr-safe x119))) (if (consp x121) (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x120) (commit x122)>
  melpa2nix-build-package()
  command-line-1(("-L" "/build/package-build" "-l" "/nix/store/6hy4n40ch3pzsmshfxrcj9bqf4wwn5ld-melpa2nix.el" "-f" "melpa2nix-build-package" "corfu" "20241014.915" "fa2be6c66ff2eb10b4b609832f25df49e90381af"))
  command-line()
  normal-top-level()
Can't read whole string
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.20250301.5ef6c42`
 - multi-user?: `yes`

 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/etc/nixPath`

### Notify maintainers

@AndersonTorres
@adisbladis
@jwiegley
@lovek323
@matthewbauer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387970
