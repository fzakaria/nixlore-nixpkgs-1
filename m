From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: avoid top level `with lib`; use `lib` before `builtins`
Date: Wed, 17 Jul 2024 17:58:57 +0000
Message-ID: <327757.c2233900233@nixpkgs.nixlore.dev>
In-Reply-To: <327757@nixpkgs.nixlore.dev>
References: <327757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327757#issuecomment-2233900233
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sure you inspected this file and found that it's not worth doing that right here right now.

Quite so. This is one of the larger and more complicated NixOS modules, and other than switching all the way to `lib.thing` style, which ~40% of the file uses, nothing felt right. So I went with the `inherit` route.

When this file along with the rest of nixpkgs gets `nixfmt`'d, I think it'll make the choice to switch to `lib.thing` really obvious and straightforward.
