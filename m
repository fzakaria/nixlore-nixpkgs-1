From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Tue, 12 Nov 2024 13:18:20 +0000
Message-ID: <355416.c2470510005@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2470510005
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this kind of safeguards it instead of just letting it start once `graphical-session.target` has reached.

Another approach would be checking for a variable, like `XDG_SESSION_DESKTOP`.
```nix
  systemd.user.services.hypridle.unitConfig.ConditionEnvironment = "XDG_SESSION_DESKTOP=Hyprland";
```
