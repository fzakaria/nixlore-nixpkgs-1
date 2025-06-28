From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unicode-paracode: does not work since latest python update
Date: Sat, 28 Jun 2025 21:00:44 +0000
Message-ID: <419447.c3016028618@nixpkgs.nixlore.dev>
In-Reply-To: <419447@nixpkgs.nixlore.dev>
References: <419447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419447#issuecomment-3016028618
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it seems that `unicode` did fix the issue in master, but did not have a release since then:
```
$ uv tool run  --python 3.13 git+https://github.com/garabik/unicode -- z
U+007A LATIN SMALL LETTER Z
UTF-8: 7a UTF-16BE: 007a Decimal: &#122; Octal: \0172
z (Z)
Uppercase: 005A
Category: Ll (Letter, Lowercase); East Asian width: Na (narrow)
Bidi: L (Left-to-Right)

$  uv tool run  --python 3.13 git+https://github.com/garabik/unicode@v2.9 -- z
Traceback (most recent call last):
  File "/Users/ilyagr/.cache/uv/archive-v0/FtDwFS96GeNu2IU4q58lr/bin/unicode", line 1068, in <module>
    main()
    ~~~~^^
  File "/Users/ilyagr/.cache/uv/archive-v0/FtDwFS96GeNu2IU4q58lr/bin/unicode", line 1065, in main
    print_characters(processed_args, options.maxcount, format_string, options.query_wikipedia, options.query_wiktionary)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/Users/ilyagr/.cache/uv/archive-v0/FtDwFS96GeNu2IU4q58lr/bin/unicode", line 725, in print_characters
    opt_uppercase = '\n{green}Uppercase:{default} {ord_uppercase:04X}'.format(**locals())
KeyError: 'green'
```
I'm not sure whether it's better to upgrade it to an unreleased version. But, perhaps it's easier to just make it use Python 3.12 for now.
