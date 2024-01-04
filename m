From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adguardhome bind_port has no effect
Date: Thu, 04 Jan 2024 16:02:06 +0000
Message-ID: <278601.c1877346303@nixpkgs.nixlore.dev>
In-Reply-To: <278601@nixpkgs.nixlore.dev>
References: <278601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278601#issuecomment-1877346303
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aquinary They changed the option to `http.address` since v0.107.36  (see https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file)

This should work
```nix
services.adguardhome = {
  enable = true;
  openFirewall = true;
  settings = {
    bind_port = 7777;
    http.address = "0.0.0.0:7777";
    schema_version = 20;
  };
};
```
You still have to set `bind_port` for `openFirewall` to work (we should fix that). `allowedTCPPorts` and `allowedUDPPorts` shouldn't be necessary
