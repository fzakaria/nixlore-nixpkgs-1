From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Mon, 07 Jul 2025 05:54:22 +0000
Message-ID: <420437.c3043564235@nixpkgs.nixlore.dev>
In-Reply-To: <420437@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#issuecomment-3043564235
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And many SyntaxWarnings from `cdxj-indexer --help`, maybe upstream should be aware of that? Or already has fixed these issues upstream?
```
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/handyurl.py:37: SyntaxWarning: invalid escape sequence '\+'
  _RE_HAS_PROTOCOL = re.compile(b"^([a-zA-Z][a-zA-Z0-9\+\-\.]*):")
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/handyurl.py:100: SyntaxWarning: invalid escape sequence '\?'
  ^(([^:/?#]+):)?(//([^/?#]*))?([^?#]*)(\?([^#]*))?(#(.*))?
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/URLRegexTransformer.py:31: SyntaxWarning: invalid escape sequence '\('
  re.compile(b"^(.*/)(\((?:[a-z]\([0-9a-z]{24}\))+\)/)([^\?]+\.aspx.*)$", re.I),
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/GoogleURLCanonicalizer.py:168: SyntaxWarning: invalid escape sequence '\]'
  input, safe=b'''!"$&'()*+,-./:;<=>?@[\]^_`{|}~''').encode(
/nix/store/bjz340ph317fr5rx61ws2dd1zbppjggk-python3.12-surt-0.3.1/lib/python3.12/site-packages/surt/IAURLCanonicalizer.py:127: SyntaxWarning: invalid escape sequence '\d'
  _RE_WWWDIGITS = re.compile(b'www\d*\.')
usage: cdxj-indexer [-h] [-o OUTPUT] [-9 | -11 | -f FIELDS |
                    -rf REPLACE_FIELDS] [--records RECORDS]
                    [--dir-root DIR_ROOT] [-p] [-s] [-c COMPRESS] [-l LINES]
                    [-d]
                    inputs [inputs ...]

cdx_indexer

positional arguments:
  inputs

options:
  -h, --help            show this help message and exit
  -o, --output OUTPUT
  -9, --cdx09
  -11, --cdx11
  -f, --fields FIELDS
  -rf, --replace-fields REPLACE_FIELDS
  --records RECORDS
  --dir-root DIR_ROOT
  -p, --post-append
  -s, --sort
  -c, --compress COMPRESS
  -l, --lines LINES
  -d, --digest-records
```
