From: "FFX3" <FFX3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ~/startwm.sh doesn't override services.xrdp.defaultWindowManager
Date: Thu, 09 Jan 2025 02:41:43 +0000
Message-ID: <372265.c2579066209@nixpkgs.nixlore.dev>
In-Reply-To: <372265@nixpkgs.nixlore.dev>
References: <372265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372265#issuecomment-2579066209
X-GitHub-Login: FFX3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case someone else has the same problem, here's a sort of work around. Really it isn't the same because other users won't be able to create a sessions, but that was actually one of my goals.

```nix
#configuration.nix

  services.xrdp = {
    enable = true;
    openFirewall = true;
    defaultWindowManager = "dash ~/.config/startwm-xrdp.sh";
  };

  home-manager.users.justinm.xdg.configFile."startwm-xrdp.sh" = {
      enable = true;
      text = "dash ~/.config/chadwm/scripts/run.sh";
  };

```
