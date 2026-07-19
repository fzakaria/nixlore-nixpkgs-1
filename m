From: "MaxiHuHe04" <MaxiHuHe04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Sun, 19 Jul 2026 17:40:13 +0000
Message-ID: <412777.c5016733354@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-5016733354
X-GitHub-Login: MaxiHuHe04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit confused at first, since #416720 removed `services.resolved.extraConfig` (although maybe #481484 re-adds it as a deprecated option). So for other people coming here in the future, the current way to disable systemd-resolved MulticastDNS seems to be:
```nix
  services.resolved.settings.Resolve = {
    MulticastDNS = false;
  };
```
