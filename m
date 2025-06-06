From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon: make fileSystems option disko-compatible
Date: Fri, 06 Jun 2025 08:37:37 +0000
Message-ID: <377406.c2948513362@nixpkgs.nixlore.dev>
In-Reply-To: <377406@nixpkgs.nixlore.dev>
References: <377406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377406#issuecomment-2948513362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heads up this caused a slightly subtle failure for me; I had in my config `"/".fsType = lib.mkForce "btrfs";` -- relying on the mkDefault coming from an imported config. Upgrading from nixos-24.04 to nixos-25.04 this resulted in:
> 
> ```
> No device specified for mount point ‘/’.
> ```
> 
> The reason is that `config.fileSystems."/".device` evaluates to null with the introduction of the `mkDefault`.
> 
> Also reported by someone on https://discourse.nixos.org/t/no-device-specified-for-mount-point/64951 which I suspect is the same issue. Perhaps it warrants a release note.

Do you want to add this to the release notes. Than I can merge it.
