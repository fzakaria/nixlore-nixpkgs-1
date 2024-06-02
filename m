From: "Luis-Licea" <Luis-Licea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Sun, 02 Jun 2024 20:32:36 +0000
Message-ID: <311189.c2144012320@nixpkgs.nixlore.dev>
In-Reply-To: <311189@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#issuecomment-2144012320
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `localsend` to `nixos/modules/module-list.nix` solved that specific program. Now the problem is that `localsend` does not get installed into the `nodes.machine`.

The line `machine.execute("localsend")` in the test script `tests/localsend.nix` returns `machine # bash: line 1: localsend: command not found`.  I also tried replacing the line with `machine.execute("${pkgs.localsend}/bin/localsend")`, but this did not work either.

Edit:
The fix was simple. I had to call `localsend_app` instead of `localsend.`
