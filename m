From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Sun, 29 Sep 2024 00:12:18 +0000
Message-ID: <339050.c2381031967@nixpkgs.nixlore.dev>
In-Reply-To: <339050@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#issuecomment-2381031967
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently testing with the following change:

```nix
  systemd.services.logrotate.serviceConfig = {
    CapabilityBoundingSet = [
      "CAP_SETUID"
      "CAP_DAC_OVERRIDE"
    ];
    SystemCallFilter = [ "@setuid" ];
  };
```
