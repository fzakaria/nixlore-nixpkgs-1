From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 16:37:51 +0000
Message-ID: <261857.c1768933653@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1768933653
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somewhat of a side note: if you are going to move towards a proper update mechanism, would it make sense to add an equivalent to `boot.loader.raspberryPi.firmwareConfig` again - i.e. some parameter that can append to `config.txt`? Although I (hopefully) have my RPi LED customization sorted with device tree overlays, the dtparams approach was a lot more user friendly (and more widely documented if you search for a way to do it).

Possibly, I'm not a fan of these RPi specific mechanisms but sometimes it seems necessary to adjust `config.txt` by hand and this would overwrite the changes. You can already provide a custom `sdImage.populateFirmwareCommands` (or `sdImage.populateFirmware` derivation with this patch) if you only import `sd-image.nix` module. 

This looks a bit weird tho - why would you have `sd-image.nix` imported and configure `sdImage` options on installation where there's no SD at all - so this is a good point to consider. Seems like a more generic module / namespace is needed (and `sd-image-*` could default to that).

We sure can get there but ideally in backwards compatible manner.
