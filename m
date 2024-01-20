From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxml2 regression (fixed in 2.12.4)
Date: Sat, 20 Jan 2024 00:40:27 +0000
Message-ID: <282180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282180
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is a regression in libxml2 causing issues with various parsing situations (in my case, python-docx-1.1.0 can't compile, because a test depends on the working behavior which the regression breaks)

This bug is about libxml2, though I discovered it in python-docx.  I'll file a bug for that to see if we can override the troublesome test.

The underlying issue in libxml2:
https://gitlab.gnome.org/GNOME/libxml2/-/issues/661

The release notes in 2.12.4 ( https://gitlab.gnome.org/GNOME/libxml2/-/releases/v2.12.4 ) refer to fixed regressions

### Steps To Reproduce
Steps to reproduce the behavior:
1. In latest unstable, try to build python311Packages.python-docx `nix-shell -p python311Packages.python-docx`

### Expected behavior
Package should build cleanly

### Screenshots
```
=================================== FAILURES ===================================
_ DescribeParseXml.it_accepts_unicode_providing_there_is_no_encoding_declaration _

self = <tests.oxml.test__init__.DescribeParseXml object at 0x7ffff51cea90>

    def it_accepts_unicode_providing_there_is_no_encoding_declaration(self):
        non_enc_decl = '<?xml version="1.0" standalone="yes"?>'
        enc_decl = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
        xml_body = "<foo><bar>føøbår</bar></foo>"
        # unicode body by itself doesn't raise
        parse_xml(xml_body)
        # adding XML decl without encoding attr doesn't raise either 
        xml_text = "%s\n%s" % (non_enc_decl, xml_body)
>       parse_xml(xml_text)

tests/oxml/test__init__.py:63: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/2hmb0kk877p4yajgrbwrprym3hsz19a9-python3.11-python-docx-1.1.0/lib/python3.11/site-packages/docx/oxml/parser.py:27: in parse_x
ml
    return cast("BaseOxmlElement", etree.fromstring(xml, oxml_parser))
src/lxml/etree.pyx:3264: in lxml.etree.fromstring
    ???
src/lxml/parser.pxi:1916: in lxml.etree._parseMemoryDocument
    ???
src/lxml/parser.pxi:1796: in lxml.etree._parseDoc
    ???
src/lxml/parser.pxi:1085: in lxml.etree._BaseParser._parseUnicodeDoc 
    ???
src/lxml/parser.pxi:618: in lxml.etree._ParserContext._handleParseResultDoc
    ???
src/lxml/parser.pxi:728: in lxml.etree._handleParseResult
    ???
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

>   ???
E     File "<string>", line 1
E   lxml.etree.XMLSyntaxError: Blank needed here, line 1, column 21

src/lxml/parser.pxi:657: XMLSyntaxError
=========================== short test summary info ============================
FAILED tests/oxml/test__init__.py::DescribeParseXml::it_accepts_unicode_providing_there_is_no_encoding_declaration -   File "<string>", 
line 1
======================== 1 failed, 1541 passed in 3.48s ========================
/nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a function conte
xt
error: builder for '/nix/store/ra48fz6x3hdpdk2iwlzzpqj1pqzmh3bi-python3.11-python-docx-1.1.0.drv' failed with exit code 1;
       last 10 log lines:
       >
       > >   ???
       > E     File "<string>", line 1
       > E   lxml.etree.XMLSyntaxError: Blank needed here, line 1, column 21
       >
       > src/lxml/parser.pxi:657: XMLSyntaxError
       > =========================== short test summary info ============================
       > FAILED tests/oxml/test__init__.py::DescribeParseXml::it_accepts_unicode_providing_there_is_no_encoding_declaration -   File "<s
tring>", line 1
       > ======================== 1 failed, 1541 passed in 3.48s ========================
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 1557: pop_var_context: head of shell_variables not a funct
ion context
       For full logs, run 'nix-store -l /nix/store/ra48fz6x3hdpdk2iwlzzpqj1pqzmh3bi-python3.11-python-docx-1.1.0.drv'.
```
### Additional context

### Notify maintainers
@eelcovisser
@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.5.13, NixOS, 24.05 (Uakari), 24.05.20240117.7576375`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixpath/nixpkgs````

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282180
