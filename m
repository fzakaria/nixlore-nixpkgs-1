From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Mon, 25 Dec 2023 11:08:44 +0000
Message-ID: <271586.c1868932165@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1868932165
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 536b7d10392b57a40f2a005f5dfc90e1744c25cf `python311Packages.pytest: clean up deps, expose testing extra` broke `libei` in `staging-next`:

```
$ nix build --no-link -f. -L libei
...
libei> Program python3 (attr, jinja2) found: NO modules: jinja2
libei> proto/meson.build:17:15: ERROR: python3 is missing modules: attr
libei> A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
