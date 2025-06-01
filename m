From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyooom: Fails with "unrecognized option ..."
Date: Sun, 01 Jun 2025 12:07:23 +0000
Message-ID: <412443.c2927122591@nixpkgs.nixlore.dev>
In-Reply-To: <412443@nixpkgs.nixlore.dev>
References: <412443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412443#issuecomment-2927122591
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each argument needs specifying separately:
```nix
services.earlyoom = {
  enable = true;
  extraArgs = [
    "--prefer"
    "(.firefox-wrappe|Web Content|Isolated Web Co)"
    "--avoid"
    ".*"
  ];
  freeMemKillThreshold = 5;
  reportInterval = 60;
};
```
Example: https://github.com/NixOS/nixpkgs/blob/fc3deaa0811756c2adc1ca85caaa1fd91fc7f8b3/nixos/modules/services/system/earlyoom.nix#L141-L143
