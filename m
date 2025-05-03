From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Sat, 03 May 2025 17:05:03 +0000
Message-ID: <400661.c2848714812@nixpkgs.nixlore.dev>
In-Reply-To: <400661@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#issuecomment-2848714812
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. Thanks for the report. Maybe we can simply add `gtk2` to the buildFHSEnv. I'd be curious if adding something like

```
  # Plex needs this to login/click on links.
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    xdgOpenUsePortal = true;
  };
```

to your nixos config works too. Will look into this a little more and see if I can find something.
