From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: xiaomi_home ping core dumps cause of capset
Date: Mon, 03 Mar 2025 04:22:43 +0000
Message-ID: <383276.c2693243293@nixpkgs.nixlore.dev>
In-Reply-To: <383276@nixpkgs.nixlore.dev>
References: <383276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383276#issuecomment-2693243293
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom integration for Xiaomi Home is what is calling ping.

https://github.com/XiaoMi/ha_xiaomi_home/blob/672e5b3f5d4f61a526bbbbea192d2e10f050ebcb/custom_components/xiaomi_home/miot/miot_network.py#L274-L295

We cannot automatically account for that unfortunately. You can try the following:

```nix
systemd.services.home-assistant.serviceConfig.SystemCallFilter = [
  "capset"
  "setuid"
];
```
