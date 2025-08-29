From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flif: init at 0.4; wuimg: init at 1.3
Date: Fri, 29 Aug 2025 17:17:36 +0000
Message-ID: <412656.c3237711579@nixpkgs.nixlore.dev>
In-Reply-To: <412656@nixpkgs.nixlore.dev>
References: <412656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412656#issuecomment-3237711579
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried reproducing your setup as best I could using the following settings and ran `wuimg` through the `nixpkgs-review` shell. It seems to work fine.

```nix
services = {
  desktopManager.gnome.enable = true;
  displayManager.gdm.enable = true;
};
```

I also tried with different image formats, including an image taken using an iPhone but that opened just fine as well.

As a last hail mary effort to reproduce the crash, I switched my system nixpkgs to the one from my fork, rebuilt the config (with Gnome still enabled ofc), restarted the system and tried different image formats and it still worked fine.

So, I’m kinda out of ideas at this point. I agree with your conclusion and would also like someone else to run it and check for crashes. If it does crash elsewhere too, then we may need to open an issue upstream.
