From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] pypy: 7.3.17 -> 7.3.19
Date: Sat, 09 Aug 2025 19:06:55 +0000
Message-ID: <408059.c3172043525@nixpkgs.nixlore.dev>
In-Reply-To: <408059@nixpkgs.nixlore.dev>
References: <408059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408059#issuecomment-3172043525
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408059`
Commit: `b9728122ba70233eaa2575eb74da3f914ee960bb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fbpanel
- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fbpanel
- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---

Error logs: `x86_64-linux`

fbpanel
<pre>plugin.h:32:38: warning: 'struct _plugin_instance' declared inside parameter list will not be visible outside of this definition or declaration
   32 |     GtkWidget *(*edit_config)(struct _plugin_instance *this);
      |                                      ^~~~~~~~~~~~~~~~
plugin.c: In function 'plugin_start':
plugin.c:188:35: error: passing argument 1 of 'this->class->constructor' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  188 |     if (!this->class->constructor(this)) {
      |                                   ^~~~
      |                                   |
      |                                   plugin_instance * {aka struct _plugin_instance *}
plugin.c:188:35: note: expected 'struct _plugin_instance *' but argument is of type 'plugin_instance *' {aka 'struct _plugin_instance *'}
plugin.c: In function 'plugin_stop':
plugin.c:202:29: error: passing argument 1 of 'this->class->destructor' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  202 |     this->class->destructor(this);
      |                             ^~~~
      |                             |
      |                             plugin_instance * {aka struct _plugin_instance *}
plugin.c:202:29: note: expected 'struct _plugin_instance *' but argument is of type 'plugin_instance *' {aka 'struct _plugin_instance *'}
make[1]: *** [../.config/rules.mk:276: plugin.o] Error 1
make[1]: Leaving directory '/build/source/panel'
make: *** [.config/rules.mk:46: panel] Error 2</pre>

---

Error logs: `aarch64-linux`

fbpanel
<pre>plugin.h:32:38: warning: 'struct _plugin_instance' declared inside parameter list will not be visible outside of this definition or declaration
   32 |     GtkWidget *(*edit_config)(struct _plugin_instance *this);
      |                                      ^~~~~~~~~~~~~~~~
plugin.c: In function 'plugin_start':
plugin.c:188:35: error: passing argument 1 of 'this->class->constructor' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  188 |     if (!this->class->constructor(this)) {
      |                                   ^~~~
      |                                   |
      |                                   plugin_instance * {aka struct _plugin_instance *}
plugin.c:188:35: note: expected 'struct _plugin_instance *' but argument is of type 'plugin_instance *' {aka 'struct _plugin_instance *'}
plugin.c: In function 'plugin_stop':
plugin.c:202:29: error: passing argument 1 of 'this->class->destructor' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  202 |     this->class->destructor(this);
      |                             ^~~~
      |                             |
      |                             plugin_instance * {aka struct _plugin_instance *}
plugin.c:202:29: note: expected 'struct _plugin_instance *' but argument is of type 'plugin_instance *' {aka 'struct _plugin_instance *'}
make[1]: *** [../.config/rules.mk:276: plugin.o] Error 1
make[1]: Leaving directory '/build/source/panel'
make: *** [.config/rules.mk:46: panel] Error 2</pre>

---

`tests.writers.simple.pypy3NoLibs` is still failing.
