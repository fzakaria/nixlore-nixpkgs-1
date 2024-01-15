From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Mon, 15 Jan 2024 18:03:27 +0000
Message-ID: <280826.c1892596295@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1892596295
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was bitten by this when attempting to update over the weekend as well. In my case it prevented login because I use smartcards for user login which made debugging difficult due to the number of reboots required.

I tend to agree with @Sorixelle that going back to having the polkit actions file in the `bin` output instead of `out`  makes the most sense. That will mean that [this line](https://github.com/nixos/nixpkgs/blob/master/nixos/modules/services/hardware/pcscd.nix#L49) of the pcsc module will again result in the polkit action file being added to the system configuration.
