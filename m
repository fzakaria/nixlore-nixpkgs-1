From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: hostsblock
Date: Mon, 30 Oct 2023 16:37:01 +0000
Message-ID: <264311.c1785604764@nixpkgs.nixlore.dev>
In-Reply-To: <264311@nixpkgs.nixlore.dev>
References: <264311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264311#issuecomment-1785604764
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is no hostsblock module you essentially must make one yourself.

<https://nixos.org/manual/nixos/stable/#sect-nixos-systemd-nixos>

>  In order to enable a systemd system service with provided upstream package, use (e.g):
>
> ```nix
> systemd.packages = [ pkgs.packagekit ];
> ```
And this is not pacman on arch, adding packages to `environment.systemPackages` alone is usually insufficient, as packages will never write outside of the store. You have to do some extra steps such as the above.
