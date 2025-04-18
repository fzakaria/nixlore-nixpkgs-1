From: "kamalmarhubi" <kamalmarhubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Fri, 18 Apr 2025 16:42:54 +0000
Message-ID: <398156.c2815826344@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2815826344
X-GitHub-Login: kamalmarhubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chadac I was able to build and launch emacs with this PR
```
nix build github:NixOS/nixpkgs/pull/398156/head#emacs-macport \
  && result/Applications/Emacs.app/Contents/MacOS/Emacs -Q --init-directory=/tmp/testing
```
and the resulting emacs has NATIVE_COMP:
```
(and (string-match "NATIVE_COMP" system-configuration-features) t)  ;; prints t
```
However I saw a lot of native compilation errors when installing, eg, magit with
```elisp
(package-install 'magit)
```
Lots of output like this in the Async-native-compile-log buffer:
```
Compiling /tmp/testing/elpa/compat-30.1.0.0/compat-30.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/compat-30.1.0.0/compat-30.el: Error: Internal native compiler error failed to compile
Compilation finished.
```
Complete Async-native-compile-log buffer
<pre>
Compiling /nix/store/0wjnx2w5slcv7a5i2j5qg2x057a1zy7r-emacs-mac-macport-29.4/share/emacs/29.4/lisp/emacs-lisp/cl-loaddefs.el.gz...
uncompressing cl-loaddefs.el.gz...
uncompressing cl-loaddefs.el.gz...done
Compilation finished.
Compiling /tmp/testing/elpa/compat-30.1.0.0/compat-30.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/compat-30.1.0.0/compat-30.el: Error: Internal native compiler error failed to compile
Compilation finished.
Compiling /tmp/testing/elpa/llama-0.6.2/llama.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/llama-0.6.2/llama.el: Error: Internal native compiler error failed to compile
Compilation finished.
Compiling /tmp/testing/elpa/transient-0.8.7/transient.el...
Compiling /tmp/testing/elpa/with-editor-3.4.3/with-editor.el...
Compiling /tmp/testing/elpa/magit-4.3.2/git-commit.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-base.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/with-editor-3.4.3/with-editor.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-base.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-git.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/git-commit.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-mode.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-process.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-transient.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-margin.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-git.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/transient-0.8.7/transient.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-autorevert.el...
ld: library 'emutls_w' not found
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-margin.el: Error: Internal native compiler error failed to compile
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-transient.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-diff.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-log.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-wip.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-autorevert.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-apply.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-wip.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-repos.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-log.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-repos.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-status.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-refs.el...
ld: library 'emutls_w' not found
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-status.el: Error: Internal native compiler error failed to compile
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-refs.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-reset.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-files.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-diff.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-reset.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-branch.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-merge.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-files.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-tag.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-merge.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
Compiling /tmp/testing/elpa/magit-4.3.2/magit-worktree.el...
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-tag.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-branch.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-notes.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-sequence.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-worktree.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-notes.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-commit.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-remote.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-sequence.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-clone.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-remote.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-commit.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-fetch.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-pull.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-clone.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-fetch.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
Compiling /tmp/testing/elpa/magit-4.3.2/magit-push.el...
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-pull.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-bisect.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-reflog.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-push.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-reflog.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-bisect.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-stash.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-blame.el...
Compiling /tmp/testing/elpa/magit-4.3.2/magit-submodule.el...
ld: library 'emutls_w' not found
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-stash.el: Error: Internal native compiler error failed to compile
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-submodule.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
Compiling /tmp/testing/elpa/magit-4.3.2/magit.el...
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-blame.el: Error: Internal native compiler error failed to compile
Compiling /tmp/testing/elpa/magit-4.3.2/magit-bookmark.el...
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-bookmark.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit.el: Error: Internal native compiler error failed to compile
ld: library 'emutls_w' not found
libgccjit.so: error: error invoking gcc driver
/tmp/testing/elpa/magit-4.3.2/magit-apply.el: Error: Internal native compiler error failed to compile
Compilation finished.
</pre>
