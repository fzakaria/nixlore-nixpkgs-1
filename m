From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: allow disk image build with `nix.enable=false;`
Date: Thu, 18 Jan 2024 09:46:04 +0000
Message-ID: <274248.c1898135750@nixpkgs.nixlore.dev>
In-Reply-To: <274248@nixpkgs.nixlore.dev>
References: <274248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274248#issuecomment-1898135750
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my commit message, I can see this in my PR:
```
Disk image build failure with nix.enable=false;

Building a NixOS disk image results in an error when compiled without Nix tooling,
as indicated by the use of the option `nix.enable = false;`. Disabling Nix tools through
this option not only deactivates general Nix tools but also deletes NixOS installer tools.
Consequently, an error is encountered in the `nixos/lib/make-disk-image.nix` file due to
the absence of the `nixos-install` component.

To address this issue, it is worth noting the availability of the `system.disableInstallerTools`
option, which serves the purpose of disabling installer tools specifically. Therefore, adjusting
the configuration by using `nix.enable = false;` should not interfere with the presence of NixOS
installation tools, as this can be managed separately through `system.disableInstallerTools`.

nixos installer: remove nix tooling dependency from nixos config

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
```
