From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-24.11 no ordering with samba module settings
Date: Sat, 23 Nov 2024 21:00:44 +0000
Message-ID: <357829.c2495653544@nixpkgs.nixlore.dev>
In-Reply-To: <357829@nixpkgs.nixlore.dev>
References: <357829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357829#issuecomment-2495653544
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar enough with Nix to tell. The DAG-based solution from that thread looks like a good idea, but then I don't think you would get merge rules if you do go that way (e.g. services.samba.settings.global."invalid users" merging from multiple modules). I think for now a good solution would be to just add an option to allow smb.conf override for more complicated use cases. Or maybe rfc-042 shouldn't be used for packages that care about ordering like samba.

The only real change I would want to see is to use `environment.etc."samba/smb.conf".source` instead of configFile so it's overrideable. Right now if you override `smb.conf` the restartTriggers don't get updated.

EDIT:
I see it like this, the issue currently is the mapping function `settings -> text`, the `settings` idea itself is good. Since we need a order-preserving mapping function for more complex setups (which is not possible without changing the `settings` format or adding out-of-band information), letting the end-user do the mapping himself is the easiest solution until we revisit that RFC or drop it.
