From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Tue, 16 Jan 2024 03:18:43 +0000
Message-ID: <264087.c1893011014@nixpkgs.nixlore.dev>
In-Reply-To: <264087@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#issuecomment-1893011014
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not having much luck testing this. Devices report in android that something went wrong when commissioning, but matter-server logs show them succeeding. Then I get the device resubscribing every few seconds. Adding a second device something gets confused and home-assistant only reports one device that toggles both devices.

I troubleshooted this tonight, and was able to reproduce it with my nanoleaf holiday string lights. Digging into the debug logs (`config.services.matter-server.logLevel = "debug";`), I received an error in the commissioning step `SendNOC`, with the error logged [here](https://github.com/project-chip/connectedhomeip/blob/181b0cb14ff007ec912f2ba6627e05dfb066c008/src/controller/CHIPDeviceController.cpp#L1441C16-L1441C40) in the chip project. 

The error was that the device was refusing to join a "fabic" that it already considered itself connected to. AFAICT, fabrics are the matter protocol way for the device to join multiple different home automation platforms, so when the device thought it was already attached to home-assistant's "fabric", it refused to join again. After factory resetting my device by [holding the power button for 10s](https://helpdesk.nanoleaf.me/en-US/how-to-control-your-holiday-string-lights-using-button-342048), I was able to commission it flawlessly. (Note that deleting in the nanoleaf / home-assistant apps did not work, but factory reset did). 

Are you by any chance using nanoleaf devices?
