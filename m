From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: php84
Date: Fri, 09 May 2025 13:36:52 +0000
Message-ID: <405580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405580
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. checkout latest master (for me right now that is `8c0e1df4532c0bcc5a943a52bdd6809cadc27e7f`)
2. `nix-build -A php84`


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

hydra is throwing 500 errors I can't check it

### Relevant log output

```console
Running phase: checkPhase

Build complete.
Don't forget to run 'make test'.


=====================================================================
PHP         : /nix/store/sm82nx02wkpnm4ma47k5lgc8wpmbkrhg-php-8.4.7/bin/php
PHP_SAPI    : cli
PHP_VERSION : 8.4.7
ZEND_VERSION: 4.4.7
PHP_OS      : Linux - Linux localhost 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
INI actual  : /build/php-8.4.7/ext/dom/tmp-php.ini
More .INIs  :
---------------------------------------------------------------------
PHP         : /nix/store/sm82nx02wkpnm4ma47k5lgc8wpmbkrhg-php-8.4.7/bin/php-cgi
PHP_SAPI    : cgi-fcgi
PHP_VERSION : 8.4.7
ZEND_VERSION: 4.4.7
PHP_OS      : Linux - Linux localhost 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
INI actual  : /build/php-8.4.7/ext/dom/tmp-php.ini
More .INIs  :
---------------------------------------------------------------------
---------------------------------------------------------------------
PHP         : /nix/store/sm82nx02wkpnm4ma47k5lgc8wpmbkrhg-php-8.4.7/bin/phpdbg
PHP_SAPI    : phpdbg
PHP_VERSION : 8.4.7
ZEND_VERSION: 4.4.7
PHP_OS      : Linux - Linux localhost 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64
INI actual  : /build/php-8.4.7/ext/dom/tmp-php.ini
More .INIs  :
---------------------------------------------------------------------
CWD         : /build/php-8.4.7/ext/dom
---------------------------------------------------------------------
Time taken      : 0.969 seconds
=====================================================================

=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
Bug #68996 (Invalid free of CG(interned_empty_string)) [tests/bug68996.phpt]
=====================================================================
make: *** [Makefile:133: test] Error 1
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/a92fiawzq8052vmgz9rvz2ra25n1lj76-php-zlib-8.4.7
shrinking /nix/store/a92fiawzq8052vmgz9rvz2ra25n1lj76-php-zlib-8.4.7/lib/php/extensions/zlib.so
checking for references to /build/ in /nix/store/a92fiawzq8052vmgz9rvz2ra25n1lj76-php-zlib-8.4.7...
patching script interpreter paths in /nix/store/a92fiawzq8052vmgz9rvz2ra25n1lj76-php-zlib-8.4.7
stripping (with command strip and flags -S -p) in  /nix/store/a92fiawzq8052vmgz9rvz2ra25n1lj76-php-zlib-8.4.7/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/24l7nc70zcs8dh1sfsgjg0q7s8nm3z2r-php-zlib-8.4.7-dev
checking for references to /build/ in /nix/store/24l7nc70zcs8dh1sfsgjg0q7s8nm3z2r-php-zlib-8.4.7-dev...
patching script interpreter paths in /nix/store/24l7nc70zcs8dh1sfsgjg0q7s8nm3z2r-php-zlib-8.4.7-dev
Extra dirs  :
VALGRIND    : Not used
=====================================================================
TIME START 2025-05-09 13:33:52
=====================================================================
PASS DOMChildNode::after(), before, replaceWith with DOMNode from wrong document throws exception [tests/DOM4_ChildNode_wrong_document.phpt]
PASS DOMNode: Element Siblings [tests/DOM4_DOMNode_ElementSiblings.phpt]
PASS DOMNode::after() [tests/DOM4_DOMNode_after.phpt]
PASS DOMNode::after() with namespace [tests/DOM4_DOMNode_after_ns.phpt]
PASS DOMNode::append() with namespace [tests/DOM4_DOMNode_append_ns.phpt]
PASS DOMNode::before() [tests/DOM4_DOMNode_before.phpt]
PASS DOMNode::before() with namespace [tests/DOM4_DOMNode_before_ns.phpt]
PASS DOMNode::prepend() with namespace [tests/DOM4_DOMNode_prepend_ns.phpt]
PASS DOMNode::remove() [tests/DOM4_DOMNode_remove.phpt]
PASS DOMNode::remove() dangling element [tests/DOM4_DOMNode_removeDanglingElement.phpt]
PASS DOMNode::replaceWith() [tests/DOM4_DOMNode_replaceWith.phpt]
PASS DOMParentNode: Child Element Handling [tests/DOM4_ParentNode.phpt]
PASS DOMParentNode: Child Element Handling [tests/DOM4_ParentNode_Fragment.phpt]
PASS DOMParentNode::append() [tests/DOM4_ParentNode_append.phpt]
PASS DOMParentNode::append() exception on invalid argument [tests/DOM4_ParentNode_append_invalidtypes.phpt]
PASS DOMParentNode::append() with attributes [tests/DOM4_ParentNode_append_with_attributes.phpt]
PASS DOMParentNode::append() with DOMNode from wrong document throws exception [tests/DOM4_ParentNode_append_wrong_document.phpt]
PASS DOMParentNode::prepend() [tests/DOM4_ParentNode_prepend.phpt]
PASS DOMAttr __construct() with no arguments. [tests/DOMAttr_construct_error_001.phpt]
PASS DOMAttr read $name property. [tests/DOMAttr_name_basic_001.phpt]
PASS Read $ownerElement with null parent. [tests/DOMAttr_ownerElement_error_001.phpt]
error: builder for '/nix/store/ffmbmay3cgq8d40k917n601s6v1c34bp-php-fileinfo-8.4.7.drv' failed with exit code 2;
       last 25 log lines:
       > =====================================================================
       > TIME END 2025-05-09 13:33:50
       >
       > =====================================================================
       > TEST RESULT SUMMARY
       > ---------------------------------------------------------------------
       > Exts skipped    :     0
       > Exts tested     :    12
       > ---------------------------------------------------------------------
       >
       > Number of tests :    59                54
       > Tests skipped   :     5 (  8.5%) --------
       > Tests warned    :     0 (  0.0%) (  0.0%)
       > Tests failed    :     1 (  1.7%) (  1.9%)
       > Tests passed    :    53 ( 89.8%) ( 98.1%)
       > ---------------------------------------------------------------------
       > Time taken      : 0.969 seconds
       > =====================================================================
       >
       > =====================================================================
       > FAILED TEST SUMMARY
       > ---------------------------------------------------------------------
       > Bug #68996 (Invalid free of CG(interned_empty_string)) [tests/bug68996.phpt]
       > =====================================================================
       > make: *** [Makefile:133: test] Error 1
       For full logs, run:
         nix log /nix/store/ffmbmay3cgq8d40k917n601s6v1c34bp-php-fileinfo-8.4.7.drv
error: 1 dependencies of derivation '/nix/store/h0rss67zrn7ykxl10r8xp9wd7zlg4nwd-php-extra-init-8.4.7.ini.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6azr6kcrqyya0ickh4mf5c5fnqj088s7-php-with-extensions-8.4.7.drv' failed to build
```

### Additional context

Hydra breaks when I try to search for php84

url: https://hydra.nixos.org/search?query=php84
![Image](https://github.com/user-attachments/assets/8c0c932e-3d3d-4117-a3f5-438dfa814319)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/s8b6phy15mzjvx56vjdd1rdd8hr07qw5-source`


### Notify maintainers

@Ma27 @drupol This seems related to https://github.com/NixOS/nixpkgs/pull/405499 ?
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
GitHub: https://github.com/NixOS/nixpkgs/issues/405580
