From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plugins don't work well for nixpkgs or NixOS
Date: Sun, 26 Mar 2023 11:27:26 +0000
Message-ID: <295035.c1988793595@nixpkgs.nixlore.dev>
In-Reply-To: <295035@nixpkgs.nixlore.dev>
References: <295035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295035#issuecomment-1988793595
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another example where it would help to have safer plugin paths is `glibc`'s `locale-archive` that changes ABI time to time and has to ideally match `glibc` version it was built against:
```
$ echo $LOCALE_ARCHIVE
/run/current-system/sw/lib/locale/locale-archive

$ nix run -f https://github.com/nixos/nixpkgs/archive/refs/tags/15.09.tar.gz hello
hello: loadlocale.c:129: _nl_intern_locale_data: Assertion `cnt < (sizeof (_nl_value_type_LC_TIME) / sizeof (_nl_value_type_LC_TIME[0]))' failed.
Aborted

$ LOCALE_ARCHIVE=/does/not/exist nix run -f https://github.com/nixos/nixpkgs/archive/refs/tags/15.09.tar.gz hello
Hello, world!
```
Note how `LOCALE_ARCHIVE` from current system (`glibc-2.35`) manages to trigger the crash `glibc` from `15.09` release (`glibc-2.21`).
