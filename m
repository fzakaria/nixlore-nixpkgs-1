From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_less:_`-R`_is_meant_to_be_set_by_default_but_it_isn?= =?utf-8?q?=E2=80=99t?=
Date: Fri, 29 Nov 2024 01:54:33 +0000
Message-ID: <354377.c2506940213@nixpkgs.nixlore.dev>
In-Reply-To: <354377@nixpkgs.nixlore.dev>
References: <354377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354377#issuecomment-2506940213
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated my system flake (on MacOS using Home Manager) today and Git no longer uses `less`. No colors, no scrollable output, just dumps the entire thing. I have no idea which commit in the various PRs and commits that are mentioned, caused this, but the fix mentioned by @azuwis does not help in my case.

What's your `inputs.nixpkgs.url`?

If it is `github:NixOS/nixpkgs/nixpkgs-unstable`, it should be fixed.

I'm using:

```
home.sessionVariables.LESS = "-RX#5";
home.sessionVariables.PAGER = "less -FRX#5";
```

in home-manager to setup less, works in both `less` "secure" mode and "non-secure" mode.

Note: You need to open a new shell for `home.sessionVariables` to take effect.

You can also take a quick test using:

```
$ LESS = "-RX#5" PAGER = "less -FRX#5" git ...
```
