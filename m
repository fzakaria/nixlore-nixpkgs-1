From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sun, 19 Jan 2025 20:22:58 +0000
Message-ID: <332296.c2601008477@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-2601008477
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this, and it's working great so far. Only issue is that after a reboot, the Thread device state is `disabled`. I suspect that it's because the systemd service starts before the network is online, and adding a dependency to `network-online.target` seems to have fixed the issue:

```
  systemd.services.otbr-agent = {
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
  };
```
