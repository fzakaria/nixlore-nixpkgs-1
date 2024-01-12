From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zeroad
Date: Fri, 12 Jan 2024 23:18:37 +0000
Message-ID: <280611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280611
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another victim of the recent libxml2 changes on master. @chvp 

### Build log

```
../../../source/ps/XML/RelaxNG.cpp: In member function 'bool RelaxNGValidator::ValidateEncoded(xmlDocPtr) const':
../../../source/ps/XML/RelaxNG.cpp:162:50: error: invalid conversion from 'void (*)(void*, xmlErrorPtr)' {aka 'void (*)(void*, _xmlError*)'} to 'xmlStructuredErrorFunc' {aka 'void (*)(void*, const _xmlError*)'} [-fpermissive]
  162 |         xmlRelaxNGSetValidStructuredErrors(ctxt, &relaxNGErrorHandler, NULL);
      |                                                  ^~~~~~~~~~~~~~~~~~~~
      |                                                  |
      |                                                  void (*)(void*, xmlErrorPtr) {aka void (*)(void*, _xmlError*)}
In file included from ../../../source/ps/XML/RelaxNG.cpp:28:
/nix/store/iqjsxkcdnvvz1bfpq960ygicc5clz9hv-libxml2-2.12.3-unstable-2023-12-14-dev/include/libxml2/libxml/relaxng.h:185:66: note:   initializing argument 2 of 'void xmlRelaxNGSetValidStructuredErrors(xmlRelaxNGValidCtxtPtr, xmlStructuredErrorFunc, void*)'
  185 |                                           xmlStructuredErrorFunc serror, void *ctx);
      |                                           ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
Xeromyces.cpp
../../../source/ps/XML/Xeromyces.cpp: In static member function 'static void CXeromyces::Startup()':
../../../source/ps/XML/Xeromyces.cpp:59:41: error: invalid conversion from 'void (*)(void*, xmlErrorPtr)' {aka 'void (*)(void*, _xmlError*)'} to 'xmlStructuredErrorFunc' {aka 'void (*)(void*, const _xmlError*)'} [-fpermissive]
   59 |         xmlSetStructuredErrorFunc(NULL, &errorHandler);
      |                                         ^~~~~~~~~~~~~
      |                                         |
      |                                         void (*)(void*, xmlErrorPtr) {aka void (*)(void*, _xmlError*)}
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280611
