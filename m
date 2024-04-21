From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Sun, 21 Apr 2024 16:31:00 +0000
Message-ID: <302192.c2068126811@nixpkgs.nixlore.dev>
In-Reply-To: <302192@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#issuecomment-2068126811
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on `aarch64-darwin` i get

``` sh
       > /nix/store/0m04cmy32vs1686pzjqajsh50arbv8m4-clang-wrapper-16.0.6/bin/cc -I"/nix/store/6s73b2138xz0k5xc2w9bf8c5ic74js46-R-4.3.2/lib/R/include" -DNDEBUG -DLIBXML -I/nix/store/05g7i28lm20a7wp3hn5pgmkxwqlxqxzs-libxml2-2.12.5-dev/include/libxml2 -DUSE_EXTERNAL_SUBSET=1 -DROOT_HAS_DTD_NODE=1 -DNO_CHECKED_ENTITY_FIELD=1 -DDUMP_WITH_ENCODING=1 -DUSE_XML_VERSION_H=1 -DXML_ELEMENT_ETYPE=1 -DXML_ATTRIBUTE_ATYPE=1 -DNO_XML_HASH_SCANNER_RETURN=1 -DLIBXML_NAMESPACE_HAS_CONTEXT=1 -DHAVE_R_CETYPE_T=1 -D__XMLSEC_FUNCTION__=__func__ -DXMLSEC_NO_SIZE_T -DXMLSEC_NO_GOST=1 -DXMLSEC_NO_GOST2012=1 -DXMLSEC_DL_LIBLTDL=1 -I/nix/store/mkfw27hp2c5fybgqkgvfh4mib9wp8y1n-xmlsec-1.2.34-dev/include/xmlsec1 -I/nix/store/05g7i28lm20a7wp3hn5pgmkxwqlxqxzs-libxml2-2.12.5-dev/include/libxml2 -I/nix/store/189j4cpdxvrcr0s2841yf2vpirw9l11h-libxslt-1.1.39-dev/include -DXMLSEC_CRYPTO_DYNAMIC_LOADING=1 -DHAVE_XML_WITH_ZLIB=1 -DHAVE_XML_HAS_FEATURE=1 -DUSE_R=1 -D_R_=1  -DHAVE_VALIDITY=1 -DXML_REF_COUNT_NODES=1 -DHAVE_LIBXML_SEC=1 -I. -DLIBXML2=1  -isystem /nix/store/rjgv94p1nnj02v0f9r2jpann9x02b4vw-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c XMLEventParse.c -o XMLEventParse.o
       > XMLEventParse.c:618:31: error: incompatible function pointer types assigning to 'xmlStructuredErrorFunc' (aka 'void (*)(void *, const struct _xmlError *)') from 'void (void *, xmlErrorPtr)' (aka 'void (void *, struct _xmlError *)') [-Wincompatible-function-pointer-types]
       >      xmlParserHandler->serror = RS_XML(structuredErrorHandler);
       >                               ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 1 error generated.
       > make: *** [/nix/store/6s73b2138xz0k5xc2w9bf8c5ic74js46-R-4.3.2/lib/R/etc/Makeconf:191: XMLEventParse.o] Error 1
       > ERROR: compilation failed for package 'XML'
       > * removing '/nix/store/8rhiqrqp3dhshbsh517iqmar6lad6pdf-r-XML-3.99-0.16/library/XML'
       For full logs, run 'nix log /nix/store/v0f32bk3np8day46ghz3fmyi7xs818p6-r-XML-3.99-0.16.drv'.
error: 1 dependencies of derivation '/nix/store/j5893qi32x0wgbkc3nhwpfwz6xihwz7h-r-biomaRt-2.58.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6nbc7i0vn6lpik375jb67s0cnd5ddxz1-r-rtracklayer-1.62.0.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-r-igraph-1.6.0.drv-0/igraph': Directory not empty
error: 1 dependencies of derivation '/nix/store/ikrmwgy898lspgp47nz02v0568vam664-r-GenomicFeatures-1.54.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sm6lkknv6l0lsadik0syg8x3d4ypqnz3-r-Rhisat2-1.18.0.drv' failed to build

nixpkgs on  fix_Rhisat2 [$?] took 20.2s 
```
