From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: 24.3.1 -> 2024.11.01
Date: Wed, 20 Nov 2024 00:19:54 +0000
Message-ID: <355735.c2487031391@nixpkgs.nixlore.dev>
In-Reply-To: <355735@nixpkgs.nixlore.dev>
References: <355735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355735#issuecomment-2487031391
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The test](https://github.com/LibreOffice/core/blob/master/sw/qa/extras/layout/layout4.cxx#L1380) doesn't look that picky, and it is a loading error of [this file](https://github.com/LibreOffice/core/blob/master/sw/qa/extras/layout/data/tdf56408-no-underflow.fodt) rather than a metrics error. I wonder if the 3.001 Noto Sans Hebrew font actually loads in LibreOffice. The 3.001 version loads fine in KDE font viewer, though, and fc-query says it has a Bold weight. Here is the diff:
```diff
 Pattern has 28 elts (size 32)
-	family: "Noto Sans Hebrew"(s)
-	familylang: "en"(s)
+	family: "Noto Sans Hebrew"(s) "Noto Sans Hebrew Light"(s)
+	familylang: "en"(s) "en"(s)
 	style: "Bold"(s)
 	stylelang: "en"(s)
 	fullname: "Noto Sans Hebrew Bold"(s)
 	fullnamelang: "en"(s)
 	slant: 0(i)(s)
 	weight: 200(f)(s)
 	width: 100(f)(s)
 	foundry: "GOOG"(s)
-	file: "/nix/store/vfivpr76g44d305lqbrnq2mhcx1gf3qw-noto-fonts-24.3.1/share/fonts/noto/NotoSansHebrew[wdth,wght].ttf"(s)
+	file: "/nix/store/ysvd72ml5mniszppbzn41vijzpyyv5v6-noto-fonts-2024.11.01/share/fonts/noto/NotoSansHebrew[wdth,wght].ttf"(s)
 	index: 458752(i)(s)
 	outline: True(s)
 	scalable: True(s)
 	charset: 
 	0000: 00000000 00002001 00000000 00000000 00000000 00000001 00000000 00000000
 	0003: 00000000 00000000 00008000 00000000 00000000 00000000 00000000 00000000
-	0005: 00000000 00000000 00000000 00000000 fffe0000 ffffffff ffff00ff 001f07ff
+	0005: 00000000 00000000 00000000 00000000 fffe0000 ffffffff ffff00ff 001f87ff
 	0020: 0001f000 00000000 00000000 00000000 00000000 00000400 00000000 00000000
 	0025: 00000000 00000000 00000000 00000000 00000000 00000000 00001000 00000000
 	00fb: e0000000 5f7fffff 0000ffdb 00000000 00000000 00000000 00000000 00000000
 (s)
 	lang: he|yi(s)
-	fontversion: 131269(i)(s)
+	fontversion: 196674(i)(s)
 	capability: "otlayout:DFLT otlayout:hebr"(s)
 	fontformat: "TrueType"(s)
 	decorative: False(s)
 	postscriptname: "NotoSansHebrew_700wght"(s)
 	color: False(s)
 	symbol: False(s)
 	variable: False(s)
 	fonthashint: True(s)
 	order: 0(i)(s)
 	namedinstance: True(s)
 	fontwrapper: "SFNT"(s)
```
The most obvious thing is the addition of the "Light" family name, maybe this broke LibreOffice.
