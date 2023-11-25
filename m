From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: fix console crash
Date: Sat, 25 Nov 2023 07:40:13 +0000
Message-ID: <269587.c1826242041@nixpkgs.nixlore.dev>
In-Reply-To: <269587@nixpkgs.nixlore.dev>
References: <269587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269587#issuecomment-1826242041
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on `nixos-unstable`, updated to 1.26.7, `veracrypt --text` shows the help text and exits 1, but doesn't crash `veracrypt --text --create` prompts for user input, but i don't know how to use this `veracrypt --text --test` also works

yes. Because you tested on `unstable`
Try running:
```
NIXPKGS_ALLOW_UNFREE=1;nix run --impure nixpkgs#veracrypt -- --text
```
to see the error on current master. (Independent of veracrypt version)
