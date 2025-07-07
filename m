From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.fwupd: Conflicting definition values for `services.fwupd.daemonSettings.EspLocation'
Date: Mon, 07 Jul 2025 14:02:14 +0000
Message-ID: <423212.c3045325051@nixpkgs.nixlore.dev>
In-Reply-To: <423212@nixpkgs.nixlore.dev>
References: <423212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423212#issuecomment-3045325051
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure this is the offending line:
> 
> [nixpkgs/nixos/modules/services/hardware/fwupd.nix](https://github.com/NixOS/nixpkgs/blob/12eab79986a43d6825ccb40b909e7310650a684b/nixos/modules/services/hardware/fwupd.nix#L187)
> 
> Line 187 in [12eab79](/NixOS/nixpkgs/commit/12eab79986a43d6825ccb40b909e7310650a684b)
> 
>  EspLocation = config.boot.loader.efi.efiSysMountPoint; 
> Happy to open a fix PR if it's just removing these

I'd use `lib.mkDefault` rather than removing. But I'm not sure if your intended config is valid per se either.
