From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dico: missing python and guile modules
Date: Sat, 23 Dec 2023 22:44:10 +0000
Message-ID: <276391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276391
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The dico package is built without Python and Guile module support even though they are added as dependencies, so the intention seems to have them included.

It can be seen in the build logs:
```
...
checking for a Python interpreter with version >= 3.0... none
...
Dico configured with the following settings:

GSASL ........................... yes
Readline ........................ yes
Preprocessor .................... NULL

Guile ........................... no
LDAP ............................ no
PAM ............................. no
Perl-compatible regexs .......... yes
Python .......................... no
WordNet ......................... no

Default server .................. gnu.org.ua
Autologin file .................. .dicologin
```
https://hydra.nixos.org/build/240690147/nixlog/1

And the modules are missing in the package files:
```
$ ls /nix/store/gwys6p4hmlpsj9h4rd4dfkygxnwj1j7v-dico-2.11/lib/dico/
dictorg.la  echo.la  gcide.la  metaphone2.la  nprefix.la  outline.la  pcre.la  stratall.la  substr.la  word.la
dictorg.so  echo.so  gcide.so  metaphone2.so  nprefix.so  outline.so  pcre.so  stratall.so  substr.so  word.so
```
I haven't investigated why Python and Guile are not detected by autoconf, I would expect having them as `buildInputs` should be enough.

### Steps To Reproduce
Try to use a Python module in the dicod configuration.

### Expected behavior
The Python and Guile modules should work (or be optional and have a way to add them).

### Notify maintainers

@lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276391
