From: "teu5us" <teu5us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.trackpoint.sensitivity setting being ignored (but hardware.trackpoint.speed set correctly!)
Date: Sun, 13 Oct 2024 18:03:24 +0000
Message-ID: <299468.c2409069976@nixpkgs.nixlore.dev>
In-Reply-To: <299468@nixpkgs.nixlore.dev>
References: <299468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299468#issuecomment-2409069976
X-GitHub-Login: teu5us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lowercasename Could you test if the following works for you?

```nix
{ config, lib, ... }:

{
  services.udev.extraHwdb =
    let
      c = config.hardware.trackpoint;
    in
    lib.optionalString c.enable ''
      evdev:name:${c.device}:dmi:*:svnLENOVO:*:pvrThinkPad*:*
       POINTINGSTICK_SENSITIVITY=${builtins.toString c.sensitivity}
    '';
}
```
