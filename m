From: "Zer0sanity" <Zer0sanity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Thu, 27 Nov 2025 05:05:20 +0000
Message-ID: <351516.c3584219555@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-3584219555
X-GitHub-Login: Zer0sanity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is a little late.  was having slowdowns/freezes running gamescope/drm/steam/arc raiders.  this excerpt from my config resolved it.  i hope this helps.   

```
  # work around for issue with capSysNice not working in gamescope.  even though it still
  # complains that it doesn't have cap nice ability to set it its own nice value.  ananicy
  # is setting it -20 (highest priority).  this could probably go into its own config since
  # ananicy-rules-cachyos has quality of life rules for a lot more then just gamescope.
  # and games.
  services.ananicy = {
    enable = true;
    package = unstablePkgs.ananicy-cpp;
    rulesProvider = unstablePkgs.ananicy-rules-cachyos;
  };
```
