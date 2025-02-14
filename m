From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: disable telemetry by default
Date: Fri, 14 Feb 2025 08:33:06 +0000
Message-ID: <381817.c2658595101@nixpkgs.nixlore.dev>
In-Reply-To: <381817@nixpkgs.nixlore.dev>
References: <381817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381817#issuecomment-2658595101
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ git grep DO_NOT_TRACK
nixos/modules/services/misc/open-webui.nix:          DO_NOT_TRACK = "True";
nixos/modules/services/monitoring/netdata.nix:        DO_NOT_TRACK = "1";
```

I see only two NixOS modules setting this, not even at the package level. I'm not sure this is "with a proven history". 

I'm against this change since those people that don't care won't ever enable it and we won't be able to improve making it easier to generate devenvs.

That's why do not track standard exists, that those that don't want to participate can enable it globally.
