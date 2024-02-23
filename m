From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 23 Feb 2024 07:55:25 +0000
Message-ID: <286522.c1960874742@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1960874742
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That looks more like a general Vivaldi/Wayland problem?

It works with plasma5/wayland and crashes with both plasma6/wayland and plasma6/x11. I replaced unstable/plasma5 with kde2nix/plasma6, and had to reboot into previous gen to leave this comment.

chromium itself worked ok though!

EDIT: on X, it `Could not find the Qt platform plugin "xcb" in ""`

EDIT: some extra context (which I can not make use of myself):

https://github.com/NixOS/nixpkgs/pull/222718

```
λ eza -l /nix/store/svawdb3xd910003l097h2gapfb7sllk9-vivaldi-6.5.3206.55/opt/vivaldi/ | rg qt
.r--r--r--  42k root  1 Jan  1970 libqt5_shim.so
.r--r--r--  29k root  1 Jan  1970 libqt6_shim.so
```

so looks like we _don't_ wrap vivaldi, but it ships some libs to auto-detect qt at runtime? :shrug:
