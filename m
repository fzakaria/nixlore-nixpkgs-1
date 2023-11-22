From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: regression bcachefs cannot be used with /dev/disk/by-* anymore
Date: Wed, 22 Nov 2023 19:49:06 +0000
Message-ID: <268123.c1823422245@nixpkgs.nixlore.dev>
In-Reply-To: <268123@nixpkgs.nixlore.dev>
References: <268123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268123#issuecomment-1823422245
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817487857
You'll need to edit your ``hardware-configuration.nix`` and replace those entries with ``UUID=(`bcachefs show-super /dev/whatever`, it will be the external UUID at the top.)``
cc @YellowOnion
