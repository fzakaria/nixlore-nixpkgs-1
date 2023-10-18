From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 16:49:50 +0000
Message-ID: <261857.c1768955506@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1768955506
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, these things would make more sense to me if they're not referencing anything SD card related at all.
Then something like `foo.firmware.populateFirmwareCommands` could use the option `foo.firmware.extraFirmwareConfig` by default to append something (nothing by default), so if you use `extraFirmwareConfig` you still get the basic stuff for free, but if you know what you're doing you can override `populateFirmwareCommands` in its entirety.

I don't know too much about (the implementation of) modules - would it otherwise be possible to use an overlay (nix overlay, not device tree overlay) to use `prev.populateFirmwareCommands` and then append to that? It would be less user friendly than having the extra config option, but if we're trying to discourage it anyway...

Alternatively, just updating the documentation/NixOS on RPi wiki would help (I can probably do something with that). But it would be good to settle on the desired way forward first.
