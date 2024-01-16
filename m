From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qgis-ltr build is failing after libxml2 upgrade
Date: Tue, 16 Jan 2024 05:25:54 +0000
Message-ID: <281266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281266
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `qgis-ltr` with latest master branch
```
nix-build -A qgis-ltr
```

### Build log

```
/build/source/pdal/XMLSchema.cpp: In member function 'bool pdal::XMLSchema::validate(xmlDocPtr, const std::string&)':
/build/source/pdal/XMLSchema.cpp:257:9: error: invalid conversion from 'void (*)(void*, xmlErrorPtr)' {aka 'void (*)(void*, _xmlError*)'} to 'xmlStructuredErrorFunc' {aka 'void (*)(void*, const _xmlError*)'} [-fpermissive]
  257 |         &SchemaParserStructuredErrorHandler, m_global_context);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |         |
      |         void (*)(void*, xmlErrorPtr) {aka void (*)(void*, _xmlError*)}
In file included from /build/source/pdal/XMLSchema.hpp:50,
                 from /build/source/pdal/XMLSchema.cpp:34:
/nix/store/iqjsxkcdnvvz1bfpq960ygicc5clz9hv-libxml2-2.12.3-unstable-2023-12-14-dev/include/libxml2/libxml/xmlschemas.h:156:65: note:   initializing argument 2 of 'void xmlSchemaSetParserStructuredErrors(xmlSchemaParserCtxtPtr, xmlStructuredErrorFunc, void*)'
  156 |                                          xmlStructuredErrorFunc serror,
      |                                          ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
[ 39%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/csf/Constraint.cpp.o
[ 39%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/csf/Particle.cpp.o
[ 39%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/csf/Rasterization.cpp.o
[ 39%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/csf/XYZReader.cpp.o
[ 39%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/csf/c2cdist.cpp.o
[ 40%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/csf/point_cloud.cpp.o
[ 40%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/delaunator.cpp.o
[ 40%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/expr/AssignParser.cpp.o
[ 40%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/expr/AssignStatement.cpp.o
[ 40%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/expr/BaseParser.cpp.o
[ 40%] Building CXX object CMakeFiles/pdal_base.dir/filters/private/expr/ConditionalExpression.cpp.o
make[2]: *** [CMakeFiles/pdal_base.dir/build.make:2386: CMakeFiles/pdal_base.dir/pdal/XMLSchema.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:739: CMakeFiles/pdal_base.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```

### Additional context

`qgis-ltr` is building with the older version of `pdal` (2.5), because it can't build with the latest version (see: https://github.com/qgis/QGIS/pull/54940). Build of `pdal 2.5` started to fail after recent `libxml2` update to version `2.12`.

### Notify maintainers

Notify @NixOS/geospatial 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281266
