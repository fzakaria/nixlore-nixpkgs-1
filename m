From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Wed, 08 Jan 2025 08:07:29 +0000
Message-ID: <372034.c2576998739@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2576998739
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reckon the shared Wayland session module should say something like that: 

```nix
{
  xdg.portal.wlr.enable = lib.mkIf enableWlrPortal true;
}
```

or ideally, it should be replaced with real modules probably so we don't have to do such a hack here.
