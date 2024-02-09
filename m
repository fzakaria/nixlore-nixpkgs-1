From: "samualtnorman" <samualtnorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubo: state-related "cannot connect to the api" error
Date: Fri, 09 Feb 2024 21:51:33 +0000
Message-ID: <265048.c1936652572@nixpkgs.nixlore.dev>
In-Reply-To: <265048@nixpkgs.nixlore.dev>
References: <265048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265048#issuecomment-1936652572
X-GitHub-Login: samualtnorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is definitely fixed. It works on my machines and mostly the sme thing in a [NixOS test](https://github.com/NixOS/nixpkgs/blob/11bc6db58203ae1180b6b349e1d669a7a244b433/nixos/tests/kubo/kubo.nix). The contents of `$IPFS_PATH/api` being `/unix/run/ipfs.sock` is normal. This is a multiaddr: https://github.com/multiformats/multiaddr/blob/5a179104a6f9e9a2c95562496c88bf514871a1d3/protocols.csv#L16, which is what Kubo expects. What I think is happening, is that you didn't add your user to the correct group as described [in the documentation of `services.kubo.settings.Addresses.API`](https://search.nixos.org/options?channel=unstable&show=services.kubo.settings.Addresses.API&from=0&size=50&sort=relevance&type=packages&query=kubo). I admit, this is pretty hidden and should probably be mentioned in the docs of `services.kubo.enable`. I think you also need to log out and back in for the group change to take effect.

I got it working thanks to your instructions however I thought you might want to know that a simple log out login was not enough to make the error go away. I needed to reboot my pc.
