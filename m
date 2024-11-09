From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_less:_`-R`_is_meant_to_be_set_by_default_but_it_isn?= =?utf-8?q?=E2=80=99t?=
Date: Sat, 09 Nov 2024 08:13:14 +0000
Message-ID: <354377.c2466113330@nixpkgs.nixlore.dev>
In-Reply-To: <354377@nixpkgs.nixlore.dev>
References: <354377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354377#issuecomment-2466113330
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely fixed by the reapply https://github.com/NixOS/nixpkgs/commit/b048be052ccff215e125b9fbef825f296dcbe599 in staging-next.

According to `less` manpage:

```
... In this mode, these features are disabled:

...

lesskey   use of lesskey files (-k and --lesskey-src)

...

Less can also be compiled to be permanently in "secure" mode.  In that case, the LESSSECURE and LESSSECURE_ALLOW variables are ignored.
```

`lesskey` feathure will be disabled in "secure" mode, then `LESSKEYIN_SYSTEM` will not work, just like home-manager option `programs.less.keys`.

I've switched to use env var to config `less`, something like:

```
    environment.sessionVariables.LESS = "-R";
    environment.sessionVariables.PAGER = "less -FRX";
```

still works on "secure" mode, and will make both `git` and `jj` happy.
