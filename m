From: "Jdogzz" <Jdogzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stirling-pdf: failed convert doc to pdf
Date: Thu, 27 Nov 2025 14:55:52 +0000
Message-ID: <408713.c3586308642@nixpkgs.nixlore.dev>
In-Reply-To: <408713@nixpkgs.nixlore.dev>
References: <408713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408713#issuecomment-3586308642
X-GitHub-Login: Jdogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been bit by the same underlying problem with unoconv. In my logs for gotenberg, this is what I'm getting as a failure in attempting to convert a docx to PDF.
```
Traceback (most recent call last):
  File \"/nix/store/0xc94968c916prjwkdhgbn5gmxm61c83-unoconv-0.9.0/bin/.unoconv-wrapped\", line 19, in <module>
    from distutils.version import LooseVersion
ModuleNotFoundError: No module named 'distutils'
```
Here's the current state of affairs:

unoconv is no longer being maintained: [https://github.com/unoconv/unoconv](https://github.com/unoconv/unoconv)

unoserver, a candidate alternative for unoconv, is not in nixpkgs yet: [https://github.com/NixOS/nixpkgs/issues/386056](https://github.com/NixOS/nixpkgs/issues/386056)

gotenberg is not going to be able to transition to a maintained alternative in a timely manner: [https://github.com/gotenberg/gotenberg/issues/1004](https://github.com/gotenberg/gotenberg/issues/1004)

Pinging nixpkg maintainers @pyrox0 (gotenberg) @bjornfor (unoconv) @TomaSajt (stirling-pdf)
