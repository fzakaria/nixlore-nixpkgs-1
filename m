From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libxml2:_2.11.5_=E2=86=92_2.12.3?=
Date: Sun, 24 Dec 2023 12:11:58 +0000
Message-ID: <274550.c1868502307@nixpkgs.nixlore.dev>
In-Reply-To: <274550@nixpkgs.nixlore.dev>
References: <274550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274550#issuecomment-1868502307
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure but I think it broke at least `apacheHttpd` and `inkscape`:

```
apache-httpd> mod_xml2enc.c: In function 'sniff_encoding':
apache-httpd> mod_xml2enc.c:212:53: error: unknown type name 'xmlChar'
apache-httpd>   212 |         ctx->xml2enc = xmlDetectCharEncoding((const xmlChar*)ctx->buf,
apache-httpd>       |                                                     ^~~~~~~
```

```
inkscape> /build/inkscape-1.3.2_2023-11-25_091e20ef0f/src/object/uri.cpp: In constructor 'Inkscape::URI::URI(const gchar*, const char*)':
inkscape> /build/inkscape-1.3.2_2023-11-25_091e20ef0f/src/object/uri.cpp:86:9: error: 'xmlFree' was not declared in this scope; did you mean 'xmlFreeURI'?
inkscape>    86 |         xmlFree(full);
inkscape>       |         ^~~~~~~
inkscape>       |         xmlFreeURI
```
