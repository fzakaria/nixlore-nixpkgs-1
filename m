From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 14:26:34 +0000
Message-ID: <312268.c2124941450@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2124941450
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [log.txt](https://github.com/NixOS/nixpkgs/files/15404455/log.txt) The log of the case of not providing font packages to the fhsenv, and font-config like:

Steam query Arial font instead generic font sans-serif from fontconfig. You can set fallback font for Arial to enforce steam use it.
For example, I set it to sans-serif so steam will use my default sans-serif font. But remember this rule MUST be before the rule you set default sans-serif font.
https://github.com/CoelacanthusHex/dotfiles/blob/465d5b7e3b821ad14b257549a75b94c5e3addd85/fontconfig/.config/fontconfig/conf.d/49-replace-latin.conf#L47-L52
You can use another font here.
And if you want this rule only affect steam, add another test rule in match:
```xml
    <test name="prgname" compare="contains" ignore-blanks="true">
      <string>steam</string>
    </test>
```
