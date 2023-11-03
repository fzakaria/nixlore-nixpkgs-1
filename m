From: "splack" <splack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Fri, 03 Nov 2023 01:57:00 +0000
Message-ID: <265014.c1791803003@nixpkgs.nixlore.dev>
In-Reply-To: <265014@nixpkgs.nixlore.dev>
References: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014#issuecomment-1791803003
X-GitHub-Login: splack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I use this where I need rsync. Overlay it for a system wide fix.

```nix
rsync = pkgs.rsync.overrideAttrs (_: _: {
  hardeningDisable = ["fortify"];
});
```
