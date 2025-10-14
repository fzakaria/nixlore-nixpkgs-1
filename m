From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Tue, 14 Oct 2025 03:36:10 +0000
Message-ID: <421549.c3399985665@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3399985665
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that this is now merged but as my flakes have just updated and I'm now seeing this i don't see a clear way to include additional/alternative OVMF firmware.

For context of relevant sections see [package](https://github.com/DaRacci/nix-config/blob/9b13ab66832e6cfbe834977910be6c997d886b5c/hosts/shared/optional/virtualisation.nix#L67-L73), [metadata](https://github.com/DaRacci/nix-config/blob/9b13ab66832e6cfbe834977910be6c997d886b5c/hosts/shared/optional/virtualisation.nix#L440-L506), [link](https://github.com/DaRacci/nix-config/blob/9b13ab66832e6cfbe834977910be6c997d886b5c/hosts/shared/optional/virtualisation.nix#L511).

The default qemu firmware does not ship with the MS enrolled variants which is why i have overridden it in the first place.

I think hard coding the metadata & firmware to only be from the used qemu package is a regression and should instead of kept the ovmf.package(s) option to allow more sources.
