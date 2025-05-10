From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libapparmor (`armv7l` cross)
Date: Sat, 10 May 2025 07:43:49 +0000
Message-ID: <405780.c2868610266@nixpkgs.nixlore.dev>
In-Reply-To: <405780@nixpkgs.nixlore.dev>
References: <405780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405780#issuecomment-2868610266
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now been pointed to the configure log, which complains:
```
configure:6059: armv7l-unknown-linux-gnueabihf-gcc -o conftest -g -O2  -I/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/include/python3.12 -I/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/include/python3.12  conftest.c  -lpython3.12 -ldl -L/nix/store/8q0sgpqv4km05yfxw00silpvbizjbqdj-libxcrypt-4.4.38/lib -lm   -L/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib  -ldl -L/nix/store/8q0sgpqv4km05yfxw00silpvbizjbqdj-libxcrypt-4.4.38/lib -lm  >&5
In file included from /nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/include/python3.12/Python.h:38,
                 from conftest.c:13:
/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/include/python3.12/pyport.h:586:2: error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
  586 | #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
      |  ^~~~~
configure:6059: $? = 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME ""
| #define PACKAGE_TARNAME ""
| #define PACKAGE_VERSION ""
| #define PACKAGE_STRING ""
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| #define PACKAGE "libapparmor1"
| #define VERSION "4.1.0"
| #define YYTEXT_POINTER 1
| /* end confdefs.h.  */
| 
|                 #include <Python.h>
| 
| int
| main (void)
| {
| 
|                 Py_Initialize();
| 
|   ;
|   return 0;
| }
configure:6069: result: no
configure:6073: error: 
  Could not link test program to Python. Maybe the main Python library has been
  installed in some non-standard library path. If so, pass it to configure,
  via the LDFLAGS environment variable.
  Example: ./configure LDFLAGS="-L/usr/non-standard-path/python/lib"
  ============================================================================
   ERROR!
   You probably have to install the development version of the Python package
   for your distribution.  The exact name of this package varies among them.
  ============================================================================
```
`LONG_BIT definition appears wrong for platform` is a bit of a cryptic error, but it seems one can't cross-compile with python with a different bit depth between host and build.
