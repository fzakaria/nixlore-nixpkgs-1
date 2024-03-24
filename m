From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is not possible to remove / disable Modem Manager
Date: Sun, 24 Mar 2024 22:07:33 +0000
Message-ID: <298741.c2016960999@nixpkgs.nixlore.dev>
In-Reply-To: <298741@nixpkgs.nixlore.dev>
References: <298741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298741#issuecomment-2016960999
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot really expect `excludePackages` to remove whatever package you want, you always need to check the module definitions.

In this case, ModemManager is brought in by NetworkManager and there is no option to disable it:

https://github.com/NixOS/nixpkgs/blob/94faf6bd44de4d4ff8da8382a847249f6d2bd589/nixos/modules/services/networking/networkmanager.nix#L136

Other than disabling NetworkManager itself:

https://github.com/NixOS/nixpkgs/blob/85a4ee7da66c15d6756a337e92cc19493b5f1d01/nixos/modules/services/x11/desktop-managers/gnome.nix#L358

If you want to make it optional, someone will need to research what effect the removal will have and then introduce an option to the NetworkManager NixOS module.
