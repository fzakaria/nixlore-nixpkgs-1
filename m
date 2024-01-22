From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Mon, 22 Jan 2024 21:46:38 +0000
Message-ID: <278969.c1904876567@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1904876567
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I was a bit surprised how the autogeneration works.

I'm going to give it a second thought, yes. I think it might be worth to just add a `services.nvidia-container-toolkit`, and keeping `virtualisation.containers.cdi` only for the static JSON definition.

> This makes me a bit worried about the maintenance burden. Maybe we can push some more things upstream so that no or less post processing is needed.

I agree completely. I take ownership of this code and to find a sweet spot for improving the upstream project; they are very welcome to this kind of improvements.

> I think generally this is fine as the generated CDI data is kind of autodetected runtime data. So generating at bootup is ok. Wouldn't puttint the CDI files somewhere in /run and use [environment.etc](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=environment.etc) to symlink to that location would take care of the removal in /etc/cdi?

Yes, I think that might be fine, still we don't want to leave dangling symlinks around so a cleanup is necessary IMO.
