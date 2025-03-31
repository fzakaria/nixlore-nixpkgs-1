From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: error with generated config
Date: Mon, 31 Mar 2025 17:43:01 +0000
Message-ID: <394799.c2766934575@nixpkgs.nixlore.dev>
In-Reply-To: <394799@nixpkgs.nixlore.dev>
References: <394799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394799#issuecomment-2766934575
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, in my case it was
```fish
if test -n $GHOSTTY_RESOURCES_DIR
  source $GHOSTTY_RESOURCES_DIR/shell-integration/fish/vendor_conf.d/ghostty-shell-integration.fish
end
```
I was using the wrong check (`test -n` instead of `set -q`), which means that the `source` statement executed even if the variable wasn't set. I guess Fish 4 now displays a warning if you try to `source` a path that doesn't exist?

Anyway, sorry for the false alarm!
