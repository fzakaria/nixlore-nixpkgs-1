From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Tue, 10 Sep 2024 06:46:37 +0000
Message-ID: <334557.c2339805632@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2339805632
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally have never come across a use case where I want to run a program after a previously scheduled unit finished. Does anyone have a use case for this? To me, it just seems like a bug if the unit is stuck in `activating` during its whole lifetime.

Either way, even with this change in place, if someone has a use case of running tasks after Renovate, they can achieve the previous behavior by adding the following lines to their config:

```nix
{
  systemd.services."renovate".serviceConfig = {
    Type = "oneshot";
    RemainAfterExit = false;
  };
}
```
