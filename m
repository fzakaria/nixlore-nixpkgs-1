From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xkb Keyboard layout fails if variant do not end including trailing comma
Date: Thu, 28 Nov 2024 20:21:04 +0000
Message-ID: <359830.c2506723686@nixpkgs.nixlore.dev>
In-Reply-To: <359830@nixpkgs.nixlore.dev>
References: <359830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359830#issuecomment-2506723686
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(to anyone who'd like to fix this, not OP)

If a trailing comma required, please also explicitly document how this should work.
```
  services.xserver.xkb = {
    layout = "us,us,de";
    variant= ",colemak_dh,"; # does this need another trailing comma?
  };
```
How I would expect this to work is: one default us layout, a us+colemak_dh layout, & a default de layout.

If a trailing comma is required, would it be:
```
variant= ",colemak_dh,,";
```
Clarifying this edge case would be a nice addition to this.
