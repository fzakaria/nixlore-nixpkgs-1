From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 21 May 2025 15:50:47 +0000
Message-ID: <409110.c2898452768@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2898452768
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact, the fact that pkgs.cacert can not be built without working certs at the moment feels like an issue to me.

I think that, if your system is that horribly out of date (I don't know exactly how old it has to be, but I assume over 5 years or so for it to really matter a lot), you should've updated way earlier, or just "re-bootstrap" it:
- Get a more up-to-date system
- Download `https://channels.nixos.org/nixos-$latestrelease/latest-nixos-minimal-$arch-linux.iso`
- Flash it to USB
- Boot on old system
- Rebuild the system configuration on the channel of the live system (you will probably run into issues if you haven't touched your config for that long)

Also, how can building such a basic security-critical package be done without working certs, like _at all_? If you want to fallback to HTTP instead, you are ultimately trusting that you are lucky and you didn't get MITM'd. (there is no way to know if you have bogus certs)

Edit: I agree on you with the Tor stuff tho. No reason to make nixpkgs explicitly support "less of it"...
