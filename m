From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building an ISO from a flake doesn't ensure that experimental-feature flakes is enabled, so `<nixpkgs>` does not evaluate
Date: Tue, 05 Mar 2024 17:39:51 +0000
Message-ID: <292465.c1979301616@nixpkgs.nixlore.dev>
In-Reply-To: <292465@nixpkgs.nixlore.dev>
References: <292465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292465#issuecomment-1979301616
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, it seems strange that they cannot share the store path. Do you know off the top of your head how the channel gets set up in the installers?

this or so aiui: https://github.com/nixos/nixpkgs/blob/94b810348a5aa74be5cdc3a1fa6787e8abbc5704/nixos/modules/installer/cd-dvd/channel.nix

> I usually use [this](https://gist.github.com/tpwrules/b0ab69330ff18da1f9842837ef290740) which I suppose sets up the registry then links the same thing to /etc/nix/inputs. The new way is the flake:nixpkgs element in NIX_PATH? I'm not very familiar with the registry yet to be honest.

the registry way/non registry way both have the same issue, it is because the channel has a different name and then inside the channel there is a nixpkgs dir iirc; there is also metadata in the channel.
