From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/common/x11.nix: Fix IceWM theme
Date: Sat, 17 May 2025 17:30:39 +0000
Message-ID: <406765.r2848358438@nixpkgs.nixlore.dev>
In-Reply-To: <406765@nixpkgs.nixlore.dev>
References: <406765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406765#pullrequestreview-2848358438
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks like a very good idea!

I looked around within the icewm themes, but didn't find anything better than `gtk2`.

Suggestion: It should suffice to just put

```nix
environment.etc."icewm/theme".text = ''Theme="gtk2/default.theme"'';
```

into `x11.nix`.  That will create a global config file that enables that theme for all user accounts, including `root`, `alice` and `bob`.
