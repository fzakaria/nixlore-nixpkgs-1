From: "meutraa" <meutraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Tue, 16 Jan 2024 10:59:18 +0000
Message-ID: <264087.c1893515325@nixpkgs.nixlore.dev>
In-Reply-To: <264087@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#issuecomment-1893515325
X-GitHub-Login: meutraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not having much luck testing this. Devices report in android that something went wrong when commissioning, but matter-server logs show them succeeding. Then I get the device resubscribing every few seconds. Adding a second device something gets confused and home-assistant only reports one device that toggles both devices.
> 
> I troubleshooted this tonight, and was able to reproduce it with my nanoleaf holiday string lights. Digging into the debug logs (`config.services.matter-server.logLevel = "debug";`), I received an error in the commissioning step `SendNOC`, with the error logged [here](https://github.com/project-chip/connectedhomeip/blob/181b0cb14ff007ec912f2ba6627e05dfb066c008/src/controller/CHIPDeviceController.cpp#L1441C16-L1441C40) in the chip project.
> 
> The error was that the device was refusing to join a "fabic" that it already considered itself connected to. AFAICT, fabrics are the matter protocol way for the device to join multiple different home automation platforms, so when the device thought it was already attached to home-assistant's "fabric", it refused to join again. After factory resetting my device by [holding the power button for 10s](https://helpdesk.nanoleaf.me/en-US/how-to-control-your-holiday-string-lights-using-button-342048), I was able to commission it flawlessly. (Note that deleting in the nanoleaf / home-assistant apps did not work, but factory reset did).
> 
> Are you by any chance using nanoleaf devices?

No, I am using Tapo 110M, Some Phillips Wiz light bulbs, and an Athom relay switch. I'm testing the commissions currently with the Tapo devices since they are easy to factory reset each time. 

The debug log is fairly massive, with this one, I factory reset a tapo 110m, commissioned it (something went wrong), though matter-server's log seems to report it working. Then repeated with a second 110m, this time matter-server reporting an error.

[main.log](https://github.com/NixOS/nixpkgs/files/13948816/main.log)

Although, this isn't always the case, sometimes they add, but home-assistant reports one device yet controls many seemingly at the same time.

I'm not sure if my network has anything to do with it, since a previous instance of home-assistant os running on a pi4 commissioned many no problem, as does google home. But just in case, my network configuration for nixos is
[network.txt](https://github.com/NixOS/nixpkgs/files/13948888/network.txt) and the resulting network 
[ip.txt](https://github.com/NixOS/nixpkgs/files/13948914/ip.txt)

I tried without avahi enabled but I'm unable to commission any devices with a timeout on mdns.
