From: "NireBryce" <NireBryce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: drm:amdgpu_device_ip_resume_phase2 fails on suspend/resume
Date: Wed, 06 Mar 2024 08:11:10 +0000
Message-ID: <287586.c1980301340@nixpkgs.nixlore.dev>
In-Reply-To: <287586@nixpkgs.nixlore.dev>
References: <287586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287586#issuecomment-1980301340
X-GitHub-Login: NireBryce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the way to make this permanent on boot, is
```
# in _suspend-bugfix.nix
{ pkgs, lib, ...}:
{
 systemd.services.bugfixSuspend-GPP0 = {
      enable = true;
      description = "Fix immediate wakeup or 'zombie suspend crash' on suspend/hibernate";
      unitConfig = {
        Type = "oneshot";
      };
      serviceConfig = {
        User = "root";
         ExecStart = "-${pkgs.bash}/bin/bash -c \"echo GPP0 > /proc/acpi/wakeup\"";
        RemainAtExit = "yes";
      };
      wantedBy = ["multi-user.target"];
    };


  systemd.services.bugfixSuspend-GPP8 = {
      enable = true;
      description = "Fix immediate wakeup or 'zombie suspend crash' on suspend/hibernate";
      unitConfig = {
        Type = "oneshot";
      };
      serviceConfig = {
        User = "root";
        ExecStart = "-${pkgs.bash}/bin/bash -c \"echo GPP8 > /proc/acpi/wakeup\"";
        RemainAtExit = "yes";
        };
      wantedBy = ["multi-user.target"];
    };
}
```

If you manually toggled them before, you'll need to make sure they're set to 'disabled' after the first time you run this, otherwise you will have to manually toggle GPP0 and GPP8 one more time if you don't reboot.

I also added 
```
environment.systemPackages = with pkgs; [ zenstates ];
systemd.services.before-sleep = {
      description = "_BUGFIX-suspend (Ryzen disable c6 suspend)";
      wantedBy = [ "sleep.target" "hibernate.target" ];
      before = [ "sleep.target" ];
      serviceConfig.Type = "oneshot";
      # serviceConfig.ExecStart="${before-sleep}";
      serviceConfig.ExecStart="zenstates --c6-disable";
  };
```
for belt-and-suspenders, but GPP0/GPP8 seem to be the issue with my b550 motherboard. (gigabyte b550m d3sh, but it seems like it's a b550 family thing)

I'm very new to nixos and there's probably better ways to do it.  This one might toggle itself if you rebuild-switch, I'm going to bed and can't troubleshoot that right now.

for root cause / debugging purposes, you can bring it back from the zombie-suspend by flicking off the power switch on the PSU, playing chicken with volatile storage, and flicking it back on within 2-3 seconds, trying to get the cards to power down before you lose the sleep state in memory.  Sometimes it doesn't work -- too soon and it hangs and you can try it again, too late and it just powers off or boots.

edit: its tomorrow, and I figured out (thanks to @toxicfrog's help) how to make it not toggle when you nixos-rebuild --switch

I'll try to write something for nixos-hardware this week if no one beats me to it.
