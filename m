From: "rzmapp" <rzmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DRBD systemd service cannot start
Date: Mon, 07 Sep 2026 23:04:00 +0000
Message-ID: <347908.c5576477632@nixpkgs.nixlore.dev>
In-Reply-To: <347908@nixpkgs.nixlore.dev>
References: <347908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347908#issuecomment-5576477632
X-GitHub-Login: rzmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very unfortunate that this bug is still active now (in 26.05 at least). The error `can not exec` is quite confusing for beginners like me, until it's clear that `drbdmeta` etc. commands not on the PATH. In addition, systemd.service option like `RemainAfterExit` is needed too.

Workaround (in addition to the usual `services.drbd.*` configuration):
```
  systemd.services.drbd = {
    path = [ pkgs.drbd ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
  };
```

Env:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.48, NixOS, 26.05 (Yarara), 26.05.8772.5dfba6236110`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/49wlvivjd5s91d215qli4crqlg3n9qwn-source` 
```
nixpkgs from pinned `https://releases.nixos.org/nixos/26.05/nixos-26.05.8772.5dfba6236110/nixexprs.tar.zst`

I'm new with Nixpkgs, but the workaround itself looks straightforward, probably experts could integrate such into the packaging here?

FYI @ryantm @astro @birkb
