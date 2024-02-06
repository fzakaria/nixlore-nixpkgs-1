From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: Fix build failures on Darwin
Date: Tue, 06 Feb 2024 21:28:51 +0000
Message-ID: <286572.c1930781083@nixpkgs.nixlore.dev>
In-Reply-To: <286572@nixpkgs.nixlore.dev>
References: <286572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286572#issuecomment-1930781083
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you post the failure logs when you try to build docs on darwin?

It's visible on hydra, e.g. https://hydra.nixos.org/build/247529793

The actual failure is in Jekyll, which fails while building nokogiri: https://cache.nixos.org/log/i3413x8ilxh853crcibnbxcy8bdb8z8z-ruby3.1-nokogiri-1.13.9.drv

```
Running phase: unpackPhase
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
buildFlags: --use-system-libraries --with-zlib-lib=/nix/store/xpq6sdqx4g4fzbwv38nkpfggs2z8784x-zlib-1.3/lib --with-zlib-include=/nix/store/v9r5skd46b87y64nyhf7l3r4s1nw45h2-zlib-1.3-dev/include --with-xml2-lib=/nix/store/6l8z385b8hbdlg5arr380av0i93n2l25-libxml2-2.12.3-unstable-2023-12-14/lib --with-xml2-include=/nix/store/wjnvyczdic0nkzzp3sz0k1vryd7zqm8p-libxml2-2.12.3-unstable-2023-12-14-dev/include/libxml2 --with-xslt-lib=/nix/store/x94049x2k17anfl8maiikcxhmv3qwv4m-libxslt-1.1.39/lib --with-xslt-include=/nix/store/9zddx6s4w01hll2rc1yxi77h67hh4m08-libxslt-1.1.39-dev/include --with-exslt-lib=/nix/store/x94049x2k17anfl8maiikcxhmv3qwv4m-libxslt-1.1.39/lib --with-exslt-include=/nix/store/9zddx6s4w01hll2rc1yxi77h67hh4m08-libxslt-1.1.39-dev/include --with-iconv-dir=/nix/store/h8x57jsgrfbvfkbdybfr9hi5w292fm0x-libiconv-50 --with-opt-include=/nix/store/h8x57jsgrfbvfkbdybfr9hi5w292fm0x-libiconv-50/include
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0/bin
  Gem home: /nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0
  Plugins dir: /nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0/plugins
Building native extensions with: '--use-system-libraries --with-zlib-lib=/nix/store/xpq6sdqx4g4fzbwv38nkpfggs2z8784x-zlib-1.3/lib --with-zlib-include=/nix/store/v9r5skd46b87y64nyhf7l3r4s1nw45h2-zlib-1.3-dev/include --with-xml2-lib=/nix/store/6l8z385b8hbdlg5arr380av0i93n2l25-libxml2-2.12.3-unstable-2023-12-14/lib --with-xml2-include=/nix/store/wjnvyczdic0nkzzp3sz0k1vryd7zqm8p-libxml2-2.12.3-unstable-2023-12-14-dev/include/libxml2 --with-xslt-lib=/nix/store/x94049x2k17anfl8maiikcxhmv3qwv4m-libxslt-1.1.39/lib --with-xslt-include=/nix/store/9zddx6s4w01hll2rc1yxi77h67hh4m08-libxslt-1.1.39-dev/include --with-exslt-lib=/nix/store/x94049x2k17anfl8maiikcxhmv3qwv4m-libxslt-1.1.39/lib --with-exslt-include=/nix/store/9zddx6s4w01hll2rc1yxi77h67hh4m08-libxslt-1.1.39-dev/include --with-iconv-dir=/nix/store/h8x57jsgrfbvfkbdybfr9hi5w292fm0x-libiconv-50 --with-opt-include=/nix/store/h8x57jsgrfbvfkbdybfr9hi5w292fm0x-libiconv-50/include'
This could take a while...
ERROR:  Error installing /nix/store/65bx0g9xjvvkcwfw7dp1b0bz50g315ms-nokogiri-1.13.9.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0/gems/nokogiri-1.13.9/ext/nokogiri
/nix/store/rn192i32ac5h9jfgcdxanl8b6z8a0vbz-ruby-3.1.4/bin/ruby extconf.rb --use-system-libraries --with-zlib-lib\=/nix/store/xpq6sdqx4g4fzbwv38nkpfggs2z8784x-zlib-1.3/lib --with-zlib-include\=/nix/store/v9r5skd46b87y64nyhf7l3r4s1nw45h2-zlib-1.3-dev/include --with-xml2-lib\=/nix/store/6l8z385b8hbdlg5arr380av0i93n2l25-libxml2-2.12.3-unstable-2023-12-14/lib --with-xml2-include\=/nix/store/wjnvyczdic0nkzzp3sz0k1vryd7zqm8p-libxml2-2.12.3-unstable-2023-12-14-dev/include/libxml2 --with-xslt-lib\=/nix/store/x94049x2k17anfl8maiikcxhmv3qwv4m-libxslt-1.1.39/lib --with-xslt-include\=/nix/store/9zddx6s4w01hll2rc1yxi77h67hh4m08-libxslt-1.1.39-dev/include --with-exslt-lib\=/nix/store/x94049x2k17anfl8maiikcxhmv3qwv4m-libxslt-1.1.39/lib --with-exslt-include\=/nix/store/9zddx6s4w01hll2rc1yxi77h67hh4m08-libxslt-1.1.39-dev/include --with-iconv-dir\=/nix/store/h8x57jsgrfbvfkbdybfr9hi5w292fm0x-libiconv-50 --with-opt-include\=/nix/store/h8x57jsgrfbvfkbdybfr9hi5w292fm0x-libiconv-50/include
checking for whether -std=c99 is accepted as CFLAGS... yes
checking for whether -Wno-declaration-after-statement is accepted as CFLAGS... yes
checking for whether -g is accepted as CFLAGS... yes
checking for whether -Winline is accepted as CFLAGS... yes
checking for whether -Wmissing-noreturn is accepted as CFLAGS... yes
checking for whether -Wno-error=unused-command-line-argument-hard-error-in-future is accepted as CFLAGS... no
Building nokogiri using system libraries.
checking for gzdopen() in -lz... yes
checking for xmlParseDoc() in -lxml2... yes
checking for xsltParseStylesheetDoc() in -lxslt... yes
checking for exsltFuncRegister() in -lexslt... yes
Using mini_portile version 2.8.0
---------- IMPORTANT NOTICE ----------
Building Nokogiri with a packaged version of libgumbo-1.0.0-nokogiri.
Configuration options: --enable-shared --disable-static
[]
Copying gumbo-parser files into tmp/x86_64-apple-darwin22/ports/libgumbo/1.0.0-nokogiri/gumbo-parser...
Running 'compile' for libgumbo 1.0.0-nokogiri... OK
Activating libgumbo 1.0.0-nokogiri (from ports/x86_64-darwin22/libgumbo/1.0.0-nokogiri)...
checking for whether -I/nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0/gems/nokogiri-1.13.9/ext/nokogiri/ports/x86_64-darwin22/libgumbo/1.0.0-nokogiri/include is accepted as CPPFLAGS... yes
checking for gumbo_parse_with_options() in gumbo.h... yes
checking for xmlHasFeature()... yes
checking for xmlFirstElementChild()... yes
checking for xmlRelaxNGSetParserStructuredErrors()... yes
checking for xmlRelaxNGSetValidStructuredErrors()... yes
checking for xmlSchemaSetValidStructuredErrors()... yes
checking for xmlSchemaSetParserStructuredErrors()... yes
checking for rb_gc_location()... yes
checking for rb_category_warning()... yes
checking for vasprintf()... yes
checking for whether -DNOKOGIRI_OTHER_LIBRARY_VERSIONS="\"libgumbo:1.0.0-nokogiri\"" is accepted as CPPFLAGS... yes
creating Makefile

current directory: /nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0/gems/nokogiri-1.13.9/ext/nokogiri
make DESTDIR\= sitearchdir\=./.gem.20240125-5258-dxffsr sitelibdir\=./.gem.20240125-5258-dxffsr clean

current directory: /nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0/gems/nokogiri-1.13.9/ext/nokogiri
make DESTDIR\= sitearchdir\=./.gem.20240125-5258-dxffsr sitelibdir\=./.gem.20240125-5258-dxffsr
compiling gumbo.c
gumbo.c:284:57: warning: implicit conversion loses integer precision: 'size_t' (aka 'unsigned long') to 'int' [-Wshorten-64-to-32]
      rb_iv_set(syntax_error, "@line", INT2NUM(position.line));
                                       ~~~~~~~ ~~~~~~~~~^~~~
gumbo.c:289:59: warning: implicit conversion loses integer precision: 'size_t' (aka 'unsigned long') to 'int' [-Wshorten-64-to-32]
      rb_iv_set(syntax_error, "@column", INT2NUM(position.column));
                                         ~~~~~~~ ~~~~~~~~~^~~~~~
gumbo.c:504:30: warning: implicit conversion loses integer precision: 'VALUE' (aka 'unsigned long') to 'int' [-Wshorten-64-to-32]
                             rb_utf8_str_new_static("encoding", 8));
                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
3 warnings generated.
compiling html4_document.c
html4_document.c:49:52: error: incompatible function pointer types passing 'void (void *, xmlErrorPtr)' (aka 'void (void *, struct _xmlError *)') to parameter of type 'xmlStructuredErrorFunc' (aka 'void (*)(void *, const struct _xmlError *)') [-Wincompatible-function-pointer-types]
  xmlSetStructuredErrorFunc((void *)rb_error_list, Nokogiri_error_array_pusher);
                                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/wjnvyczdic0nkzzp3sz0k1vryd7zqm8p-libxml2-2.12.3-unstable-2023-12-14-dev/include/libxml2/libxml/xmlerror.h:898:29: note: passing argument to parameter 'handler' here
                                 xmlStructuredErrorFunc handler);
                                                        ^
html4_document.c:109:52: error: incompatible function pointer types passing 'void (void *, xmlErrorPtr)' (aka 'void (void *, struct _xmlError *)') to parameter of type 'xmlStructuredErrorFunc' (aka 'void (*)(void *, const struct _xmlError *)') [-Wincompatible-function-pointer-types]
  xmlSetStructuredErrorFunc((void *)rb_error_list, Nokogiri_error_array_pusher);
                                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/wjnvyczdic0nkzzp3sz0k1vryd7zqm8p-libxml2-2.12.3-unstable-2023-12-14-dev/include/libxml2/libxml/xmlerror.h:898:29: note: passing argument to parameter 'handler' here
                                 xmlStructuredErrorFunc handler);
                                                        ^
html4_document.c:149:18: warning: implicit conversion loses integer precision: 'long' to 'int' [-Wshorten-64-to-32]
  return INT2NUM((long)doc->type);
         ~~~~~~~ ^~~~~~~~~~~~~~~
1 warning and 2 errors generated.
make: *** [Makefile:247: html4_document.o] Error 1

make failed, exit code 2

Gem files will remain installed in /nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0/gems/nokogiri-1.13.9 for inspection.
Results logged to /nix/store/jlk7lx9pchf2h1wgph36m1m1pnbqhh53-ruby3.1-nokogiri-1.13.9/lib/ruby/gems/3.1.0/extensions/x86_64-darwin-22/3.1.0/nokogiri-1.13.9/gem_make.out
```
