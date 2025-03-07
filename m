From: "JaviMerino" <JaviMerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: elisp-packages.async
Date: Fri, 07 Mar 2025 12:40:48 +0000
Message-ID: <387896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387896
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

To reproduce:

`nix build -L --impure --expr '(import <nixpkgs> {}).emacs.pkgs.withPackages(epkgs: [ epkgs.async epkgs.copy-as-format ])'`

with a nixpkgs that is after 3761a22c768ba20b6c3f97751898ffb64aace5b9, the commit that introduces the build failure according to git bisect.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1y81yfhw3nr87x020phxv8bc8hg01kvi-source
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
  package-read-from-string("((emacs \"24.4\"))")
  lm-package-requires()
  (cond ((fboundp 'lm-package-requires) (lm-package-requires)) ((fboundp 'package--prepare-dependencies) (let* ((require-lines (and t (lm-header-multiline "package-requires")>
  (package-desc-from-define name version (or (save-excursion (goto-char (point-min)) (and (re-search-forward "^;;; [^ ]*\\.el ---[ \11]*\\(.*?\\)[ \11]*\\(-\\*-.*-\\*-[ \11]*>
  (progn (insert-file-contents file) (setq maintainers (if (fboundp 'lm-maintainers) (lm-maintainers) (with-no-warnings (let* ((maintainer (and t (lm-maintainer)))) (if maint>
  (unwind-protect (progn (insert-file-contents file) (setq maintainers (if (fboundp 'lm-maintainers) (lm-maintainers) (with-no-warnings (let* ((maintainer (and t (lm-maintain>
  (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (insert-file-contents file) (setq maintainers (if (fboundp 'lm-maintainers) (lm-maintainers) (with-no-w>
  (let ((temp-buffer (generate-new-buffer " *temp*" t))) (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (insert-file-contents file) (setq maintainers (i>
  (and (file-exists-p file) (let ((temp-buffer (generate-new-buffer " *temp*" t))) (save-current-buffer (set-buffer temp-buffer) (unwind-protect (progn (insert-file-contents >
  (let* ((name (eieio-oref rcp 'name)) (version (eieio-oref rcp 'version)) (commit (eieio-oref rcp 'commit)) (file (concat name ".el")) (file (or (car (rassoc file files)) fi>
  package-build--desc-from-library(#<package-github-recipe package-github-recipe-5af173> (("async-bytecomp.el" . "async-bytecomp.el") ("async-package.el" . "async-package.el">
  (or (package-build--desc-from-package rcp files) (package-build--desc-from-library rcp files 'tar) (package-build--error name "%s[-pkg].el matching package name is missing">
  (let* ((target (expand-file-name (concat name "-" version) tmp-dir)) (desc (or (package-build--desc-from-package rcp files) (package-build--desc-from-library rcp files 'tar>
  (unwind-protect (let* ((target (expand-file-name (concat name "-" version) tmp-dir)) (desc (or (package-build--desc-from-package rcp files) (package-build--desc-from-librar>
  (let* ((name (eieio-oref rcp 'name)) (version (eieio-oref rcp 'version)) (tmp-dir (file-name-as-directory (make-temp-file name t)))) (unwind-protect (let* ((target (expand->
  package-build--build-multi-file-package(#<package-github-recipe package-github-recipe-5af173> (("async-bytecomp.el" . "async-bytecomp.el") ("async-package.el" . "async-pack>
  (if (> (length files) 1) (package-build--build-multi-file-package rcp files) (package-build--build-single-file-package rcp files))
  (let ((files (package-build-expand-files-spec rcp t))) (if files nil (error "Unable to find files matching recipe patterns")) (if (> (length files) 1) (package-build--build>
  (let* ((default-directory (package-recipe--working-tree rcp))) (let ((files (package-build-expand-files-spec rcp t))) (if files nil (error "Unable to find files matching re>
  melpa2nix-build-package-1(#<package-github-recipe package-github-recipe-5af173>)
  (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eieio-oset v 'version version)) (melpa2nix-build-packa>
  (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* ((v recipe)) (eie>
  (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (let* ((v recipe)) (eieio-oset v 'commit commit)) (let* (>
  (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-lookup package))) (le>
  (if (consp x121) (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x120) (commit x122)) (let ((recipe (package-recipe-look>
  (let* ((x120 (car-safe x119)) (x121 (cdr-safe x119))) (if (consp x121) (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package x118) (version x>
  (if (consp x119) (let* ((x120 (car-safe x119)) (x121 (cdr-safe x119))) (if (consp x121) (let* ((x122 (car-safe x121)) (x123 (cdr-safe x121))) (if (null x123) (let ((package>
  (let* ((x118 (car-safe command-line-args-left)) (x119 (cdr-safe command-line-args-left))) (if (consp x119) (let* ((x120 (car-safe x119)) (x121 (cdr-safe x119))) (if (consp >
  (if (consp command-line-args-left) (let* ((x118 (car-safe command-line-args-left)) (x119 (cdr-safe command-line-args-left))) (if (consp x119) (let* ((x120 (car-safe x119)) >
  melpa2nix-build-package()
  command-line-1(("-L" "/build/package-build" "-l" "/nix/store/6hy4n40ch3pzsmshfxrcj9bqf4wwn5ld-melpa2nix.el" "-f" "melpa2nix-build-package" "async" "20241126.810" "b99658e83>
  command-line()
  normal-top-level()
Can't read whole string
```
### Additional context

The build failure was introduced by #387185 . Hydra hasn't tried to build the package after #387185 was merged.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250305.d69ab0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/b19xi89pgm1arig3l9xqn1h81zjd1j91-source`

### Notify maintainers

@jian-lin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/387896
