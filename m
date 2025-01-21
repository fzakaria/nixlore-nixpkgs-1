From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use dbus broker per default
Date: Tue, 21 Jan 2025 23:42:31 +0000
Message-ID: <299476.c2605966049@nixpkgs.nixlore.dev>
In-Reply-To: <299476@nixpkgs.nixlore.dev>
References: <299476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299476#issuecomment-2605966049
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the thread of https://github.com/NixOS/nixpkgs/issues/302771, I do have a reproducer / fix for a impermance / tmpfs setup addressing https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2084602639.

> > The notice and old timestamps are probably related to my "Erase Your Darlings" setup somehow?
>
> If that is really the case, I wouldn't put the burdem to fix this onto NixOS. That setup is highly experimental and known to be easily broken.
>
> Do we have some logs? A minimal reproducer? So far no one could reproduce your issue.

dbus-broker's  [service](https://github.com/bus1/dbus-broker/blob/5d34d91b138fc802a016aa68c093eb81ea31139c/src/units/system/dbus-broker.service.in#L15) happens to use `ProtectSystem=full` which requires the presence of `/usr`.  For example, here's the error with `fwupd.service` (not using dbus-broker because it's hard to get logs).
```text
Jan 18 20:00:51 tetuya (fwupd)[3934]: fwupd.service: Failed to set up mount namespacing: /usr: No such file or directory
Jan 18 20:00:51 tetuya (fwupd)[3934]: fwupd.service: Failed at step NAMESPACE spawning /nix/store/3852m36xhizwr637z6gjl2jbi3vhp3rd-fwupd-2.0.3/libexec/fwupd/fwupd: No such file or directory
```
With an ephemeral root it's possible to have no `/usr`, and I guess dbus-broker launches early enough for this to be the case. By default, nixos creates `/usr/bin/env`, but it's possible to disable this with `environment.usrbinenv = null`.

https://github.com/NixOS/nixpkgs/blob/c64c46bac5c2e701a2cf912afeaf98f3a912cbae/nixos/modules/system/activation/activation-script.nix#L199-L209

So one can just make `/usr` as early as possible. Personally, I use the following nixos config which generates systemd wrappers that automatically create and destroy `/usr` after the service has started and accounts for reloads.

nixos config
```nix
{ lib, ... }:

let
  usr-services = [ "dbus-broker.service" ];
  usr-service = {
    unitConfig.DefaultDependencies = "no";
    serviceConfig.Type = "oneshot";
    wantedBy = usr-services;
  };
  usr-service-reload = lib.attrsets.recursiveUpdate usr-service {
    unitConfig.ReloadPropagatedFrom = usr-services;
    serviceConfig.RemainAfterExit = "yes";
    script = " "; # no-op
    wantedBy = [ ];
    upheldBy = usr-services;
  };
in
{
  environment.usrbinenv = null;
  systemd.services = rec {
    mkdir-usr = usr-service // {
      script = "mkdir -p /usr";
      before = usr-services;
    };
    mkdir-usr-reload = usr-service-reload // {
      reload = mkdir-usr.script;
      before = usr-services;
    };
    rmdir-usr = usr-service // {
      script = "rmdir --ignore-fail-on-non-empty /usr";
      after = usr-services;
    };
    rmdir-usr-reload = usr-service-reload // {
      reload = rmdir-usr.script;
      after = usr-services;
    };
  };
}
```
> I'll reiterate that "it's faster" isn't an argument for a component where speed barely matters and has never been an issue.
>
> If other distros have reasons for switching other than "new shiny thing", I'd like to hear those and see whether they apply to us.

For what it's worth, dbus has a longstanding bug with systemd's `DynamicUser=true` which breaks a nontrivial amount of services (see e.g. https://github.com/systemd/systemd/issues/22737, https://github.com/NixOS/nixpkgs/issues/374959). Personally I am ambivalent about switching the default to dbus-broker.
