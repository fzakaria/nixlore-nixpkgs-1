From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Sun, 29 Jun 2025 10:24:18 +0000
Message-ID: <420887.c3016558175@nixpkgs.nixlore.dev>
In-Reply-To: <420887@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#issuecomment-3016558175
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, it fails because `unicode` cannot find `$ucdtxt` inside the `checkPhase` environment. (This doesn't seem to be a problem for the runtime environment). I tried a few things, but couldn't figure out how to make it find the file. The error is along the lines of:
>
> ```
> ...
>        > Testing: /nix/store/ll3h2abnfvg4s93si26ckcbngrwslj2i-unicode-3.2-1/bin/unicode --brief z
>        > 1,9d0
>        > <
>        > < Cannot find UnicodeData.txt, please place it into
>        > < /usr/share/unidata/UnicodeData.txt,
>        > < /nix/store/zb9gj5w7xmc78bx5hm687yy28ijn9852-UnicodeData.txt, ~/.unicode/ or current
>        > < working directory (optionally you can gzip, bzip2 or xz it).
>        > < Without the file, searching will be much slower, using internal version 15.1.0
>        > <
>        > < You can donwload the file from http://www.unicode.org/Public/16.0.0/ucd/UnicodeData.txt (or replace 16.0.0 with current Unicode version); or run /nix/store/ll3h2abnfvg4s93si26ckcbngrwslj2i-unicode-3.2-1/bin/unicode --download
>        > <
> ```
>
> where `/nix/store/zb9gj5w7xmc78bx5hm687yy28ijn9852-UnicodeData.txt` is the correct path to the file.

The postFixup
```
  postFixup = ''
    substituteInPlace "$out/bin/.unicode-wrapped" \
      --replace "/usr/share/unicode/UnicodeData.txt" "$ucdtxt"
  '';
```
to inject the UnicodeData.txt does not work anymore with the new version and has to be adapted. I appreciate everything else in this PR, thank y'all :smiley:
