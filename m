From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: no internet on `networking.nftables.enable`
Date: Tue, 21 Oct 2025 00:39:42 +0000
Message-ID: <416031.c3424247482@nixpkgs.nixlore.dev>
In-Reply-To: <416031@nixpkgs.nixlore.dev>
References: <416031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416031#issuecomment-3424247482
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to say at first that trusting virbr0 wholesale would not be the right fix at all. But it probably is fine. libvirt adds its own nft tables but before nft gets to evaluating those, the packets are dropped by `chain input` in `table inet nixos-fw`, which is where the trusted interface would add the rule anyway. The only concern with making this part of the module is that virbr0 might not always be the right name?
