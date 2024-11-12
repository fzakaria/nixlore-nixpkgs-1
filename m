From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Tue, 12 Nov 2024 08:12:14 +0000
Message-ID: <347651.c2469856189@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2469856189
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
    systemd.user.services.hypridle.wantedBy = [ (if config.programs.hyprland.withUWSM then "wayland-session@Hyprland.target" else "graphical-session.target") ];
```

This should fix the issue if UWSM is used. We can enable withUWSM by default after the branch off.
