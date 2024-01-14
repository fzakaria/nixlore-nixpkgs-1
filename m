From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Sun, 14 Jan 2024 07:49:46 +0000
Message-ID: <267301.c1890875290@nixpkgs.nixlore.dev>
In-Reply-To: <267301@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#issuecomment-1890875290
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a build error for ``PDAL`` which is a bit unexpected I guess?

~~~
error: builder for '/nix/store/34r5sjavrbr7pjhj3a176zk96pizk999-pdal-2.5.6.drv' failed with exit code 2;
       last 25 log lines:
       > [ 36%] Building CXX object CMakeFiles/pdal_base.dir/pdal/StageExtensions.cpp.o
       > [ 36%] Building CXX object CMakeFiles/pdal_base.dir/pdal/StageFactory.cpp.o
       > [ 37%] Building CXX object CMakeFiles/pdal_base.dir/pdal/Streamable.cpp.o
       > [ 37%] Building CXX object CMakeFiles/pdal_base.dir/pdal/SubcommandKernel.cpp.o
       > [ 37%] Building CXX object CMakeFiles/pdal_base.dir/pdal/Writer.cpp.o
       > [ 37%] Building CXX object CMakeFiles/pdal_base.dir/pdal/XMLSchema.cpp.o
       > [ 37%] Building CXX object CMakeFiles/pdal_base.dir/pdal/compression/DeflateCompression.cpp.o
       > [ 37%] Building CXX object CMakeFiles/pdal_base.dir/pdal/compression/LazPerfVlrCompression.cpp.o
       > /build/source/pdal/XMLSchema.cpp: In member function 'bool pdal::XMLSchema::validate(xmlDocPtr, const std::string&)':
       > /build/source/pdal/XMLSchema.cpp:257:9: error: invalid conversion from 'void (*)(void*, xmlErrorPtr)' {aka 'void (*)(void*, _xmlError*)'} to 'xmlStructuredErrorFunc' {aka 'void (*)(void*, const _xmlError*)'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
       >   257 |         &SchemaParserStructuredErrorHandler, m_global_context);
       >       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >       |         |
       >       |         void (*)(void*, xmlErrorPtr) {aka void (*)(void*, _xmlError*)}
       > In file included from /build/source/pdal/XMLSchema.hpp:50,
       >                  from /build/source/pdal/XMLSchema.cpp:34:
       > /nix/store/iqjsxkcdnvvz1bfpq960ygicc5clz9hv-libxml2-2.12.3-unstable-2023-12-14-dev/include/libxml2/libxml/xmlschemas.h:156:65: note:   initializing argument 2 of 'void xmlSchemaSetParserStructuredErrors(xmlSchemaParserCtxtPtr, xmlStructuredErrorFunc, void*)'
       >   156 |                                          xmlStructuredErrorFunc serror,
       >       |                                          ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
       > [ 38%] Building CXX object CMakeFiles/pdal_base.dir/pdal/compression/ZstdCompression.cpp.o
       > [ 38%] Building CXX object CMakeFiles/pdal_base.dir/pdal/pdal_config.cpp.o
       > make[2]: *** [CMakeFiles/pdal_base.dir/build.make:2386: CMakeFiles/pdal_base.dir/pdal/XMLSchema.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:739: CMakeFiles/pdal_base.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/34r5sjavrbr7pjhj3a176zk96pizk999-pdal-2.5.6.drv'.
error: 1 dependencies of derivation '/nix/store/219shfbf0y2sljyfi97bs9r1ifa02f3p-grass-8.3.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qsc6v3k5r3af0pjh3wq3br11n9l987hn-qgis-ltr-unwrapped-3.28.14.drv' failed to build
error: 2 dependencies of derivation '/nix/store/3v0hbpdff85d575vb8jhpnmd2bda2lim-qgis-unwrapped-3.34.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f9zjmknpw2lgrcc9d9p553nfyww1lgvg-qgis-3.28.14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l20aw7b6zh7yik6wqhrrzmjfwcjbq2z6-qgis-3.34.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/iwzfrx7r1gl8gsi5k4z3blb7mnp99q0k-review-shell.drv' failed to build

~~~
