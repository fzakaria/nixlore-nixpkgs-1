From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Tue, 12 Nov 2024 12:29:02 +0000
Message-ID: <347651.c2470405501@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2470405501
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be in favor of keeping it.

Another implementation I could think of is checking for something Hyprland specific, like a directory/file that only exists when Hyprland session is running for instance.

What I am doing with sched-ext for example: https://github.com/NixOS/nixpkgs/pull/352300/files#diff-999da5c78431b99032ddb89d748beb2fcce2d46ea5a95fb5195cdec042dde310R86

```nix
  systemd.user.services.hypridle.unitConfig.ConditionPathIsDirectory = "/run/user/1000/hypr";
```

`/run/user/1000/hypr` afaik this directory only exists during a Hyprland session.

EDIT:
According to https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html, we should be using `%U` to get the UID for the user.

So a proper solution would be:
```nix
  systemd.user.services.hypridle.unitConfig.ConditionPathIsDirectory = "/run/user/%U/hypr";
```
