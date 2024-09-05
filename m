From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/firewall: fix reverse path check failures with IPsec"
Date: Thu, 05 Sep 2024 18:32:55 +0000
Message-ID: <339393.c2332392924@nixpkgs.nixlore.dev>
In-Reply-To: <339393@nixpkgs.nixlore.dev>
References: <339393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339393#issuecomment-2332392924
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The contributor of this feature does not seem interested in working towards a solution that does not break systems running kernels built with "autoModules = false" while supporting this feature, and as this silently breaks firewalls into an insecure state and poses an immediate security issue I propose this be reverted until a solution that does not break such systems is proposed.

It's not that I'm not interested, I think it's simply not possible: to not have IPsec packets fail the reverse path check we must add these rules and the kernel must have the nft_xfrm module to load the firewall with these rules.

The only way I see would be to add the rules conditionally on the kernel having the right modules. You can't inspect the kernel config file because requires IFD, I've found a couple of modules using `kernel.features`, but I don't understand how that works.
