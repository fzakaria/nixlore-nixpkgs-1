From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daff: init at 1.3.46
Date: Mon, 26 Feb 2024 16:17:00 +0000
Message-ID: <291597.c1964554543@nixpkgs.nixlore.dev>
In-Reply-To: <291597@nixpkgs.nixlore.dev>
References: <291597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291597#issuecomment-1964554543
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'm surprised about:
```
❯ nix shell .#python3Packages.daff
❯ daff
Traceback (most recent call last):
  File "/nix/store/h4238v7vy9q9hv7j0wk8fzixk1nkak97-python3.11-daff-1.3.46/bin/.daff-wrapped", line 6, in <module>
    from daff import main
  File "/nix/store/h4238v7vy9q9hv7j0wk8fzixk1nkak97-python3.11-daff-1.3.46/bin/daff.py", line 2
    PATH=${PATH:+':'$PATH':'}
         ^
SyntaxError: invalid syntax
❯ daff.py 
daff can produce and apply tabular diffs.
Call as:
  daff a.csv b.csv
  daff [--color] [--no-color] [--output OUTPUT.csv] a.csv b.csv
  daff [--output OUTPUT.html] a.csv b.csv
  daff [--www] a.csv b.csv
  daff parent.csv a.csv b.csv
  daff --input-format sqlite a.db b.db
  daff patch [--inplace] a.csv patch.csv
[...]
```
What do I need to do such that the `daff` executable is interpreted correctly (i.e. not by python)?
