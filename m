From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epr error opening epub
Date: Mon, 19 Aug 2024 17:59:20 +0000
Message-ID: <335871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335871
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When opening an epub with epr:
```
Traceback (most recent call last):
  File "/nix/store/cdbnsarr0raxbssssnr2p8fb25qlimla-epr-2.4.13/bin/.epr-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/cdbnsarr0raxbssssnr2p8fb25qlimla-epr-2.4.13/lib/python3.12/site-packages/epr.py", line 1268, in main
    curses.wrapper(preread, file)
  File "/nix/store/04gg5w1s662l329a8kh9xcwyp0k64v5a-python3-3.12.4/lib/python3.12/curses/__init__.py", line 94, in wrapper
    return func(stdscr, *args, **kwds)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cdbnsarr0raxbssssnr2p8fb25qlimla-epr-2.4.13/lib/python3.12/site-packages/epr.py", line 1139, in preread
    epub = Epub(file)
           ^^^^^^^^^^
  File "/nix/store/cdbnsarr0raxbssssnr2p8fb25qlimla-epr-2.4.13/lib/python3.12/site-packages/epr.py", line 145, in __init__
    ).get("href")
      ^^^
AttributeError: 'NoneType' object has no attribute 'get'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p epr`
2. `epr Phoenix.epub` (obtained from https://hexdocs.pm/phoenix/Phoenix.epub)
3. ...

### Expected behavior
Book opens

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335871
