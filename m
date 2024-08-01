From: "StellarSt0rm" <StellarSt0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Thu, 01 Aug 2024 00:26:18 +0000
Message-ID: <317282.c2261707848@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2261707848
X-GitHub-Login: StellarSt0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you enable kanata without a reboot using commands like `nixos-rebuild test` or `nixos-rebuild switch`

Yes, without reboot.

> And is `hardware.uinput.enable = false` before you enable kanata?

`hardware.uinput.enable` wasn't defined to true, i had to specifically add `hardware.uinput.enable = true` for it to work. So it probably was set to `false`.

EDIT: Maybe the problem is with the order the modules are being enabled in -and the services-, because kanata enables uinput when it's enabled, but it has been enabled first, so maybe that changes the order the services are enabled in? So the kanata service enables before uinput, and it fails because uinput inst enabled yet, thus uinput doesnt get enabled because the rebuild failed
