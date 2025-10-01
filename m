From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Wed, 01 Oct 2025 01:23:01 +0000
Message-ID: <262427.c3354335676@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3354335676
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaelbrusegard I _think_ I might have figured this out in your config.  Your Macchiato configuration is using `aarch64-linux`, and your `mkSystem` function is using `inputs.nixos-raspberrypi.lib.nixosSystem` for `aarch64-linux` instead of `inputs.nixpkgs.lib.nixosSystem`.  The `nixos-raspberrypi` repo you added as an input, is depending on an older version of `nixpkgs` in its repo that doesn't have homebridge yet.  I think overriding the `nixpkgs` input in your flake should fix it.
```
nixos-raspberrypi = {
  url = "github:nvmd/nixos-raspberrypi?shallow=1";
  inputs.nixpkgs.follows = "nixpkgs";
};
```
