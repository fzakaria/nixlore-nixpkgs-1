From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xsltproc` from `libxslt` produces broken man pages from docbook files
Date: Tue, 03 Sep 2024 05:35:30 +0000
Message-ID: <339078.c2325639798@nixpkgs.nixlore.dev>
In-Reply-To: <339078@nixpkgs.nixlore.dev>
References: <339078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339078#issuecomment-2325639798
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original issue reported in #299081 seems to be different, however [this comment](https://github.com/NixOS/nixpkgs/issues/299081#issuecomment-2266028957) is about the same thing that I've noticed.

I've done a bit of digging why the `xdg-user-dir` is unaffected and it turns out that it is using online stylesheets while `xmlto` and `xdg-mime` are using those found `docbook-xsl-ns` package, i.e., (simplified)
```sh
xsltproc http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl xdg-user-dir.xml
```
vs.
```sh
xsltproc "/nix/store/[hash]-docbook-xsl-ns-1.79.2/xml/xsl/docbook/manpages/docbook.xsl" xdg-mime.xml
```
The latter is probably the right choice for reproducibility purposes but it currently generates broken man pages.
