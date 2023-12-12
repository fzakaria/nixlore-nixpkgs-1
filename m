From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: fix build
Date: Tue, 12 Dec 2023 04:44:37 +0000
Message-ID: <273677.c1851292713@nixpkgs.nixlore.dev>
In-Reply-To: <273677@nixpkgs.nixlore.dev>
References: <273677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273677#issuecomment-1851292713
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have linux so I cannot test this but removing host-specific if-guards is always nice.  I don't know anything about automake. Or autoconf. I don't even know what the difference is between the two. 🤷‍♀️🙂

Long story short, they're the old GNU way to do a build system on UNIX-like systems. From the various GNU sites:

> [GNU Automake](https://www.gnu.org/software/automake/) is a tool for automatically generating Makefile.in files compliant with the GNU Coding Standards. Automake requires the use of [GNU Autoconf](https://www.gnu.org/software/autoconf/autoconf.html).
>
> Autoconf is an extensible package of M4 macros that produce shell scripts to automatically configure software source code packages. These scripts can adapt the packages to many kinds of UNIX-like systems without manual user intervention. Autoconf creates a configuration script for a package from a template file that lists the operating system features that the package can use, in the form of M4 macro calls.
>
> Producing configuration scripts using Autoconf requires [GNU M4](https://www.gnu.org/software/m4/m4.html).

It's a maze of twisty shell scripts and domain-specific languages.

> I'm surprised the version of automake is hard-coded like that--is that normal?

No, and on Linux, it's not required -- `clisp` builds successfully. On MacOS, when I try to use bare `autoconf`, I get this error:

```
autoreconf: error: cannot create /build-aux: No such file or directory
```

Like everything, I bet this too could be worked around.
