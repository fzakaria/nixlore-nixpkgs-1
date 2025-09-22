From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Mon, 22 Sep 2025 11:09:41 +0000
Message-ID: <420722.c3318289324@nixpkgs.nixlore.dev>
In-Reply-To: <420722@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#issuecomment-3318289324
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi, since #443685 has reached nixos-25.05, my mautrix-whatsapp bridge fails to start:
> > ...
> 
> the change on the option is not in 25.05, it's only in unstable

Hi @Kabbone , thanks for your answer!

Are you sure, that stable is not affected?

From my understanding:
- latest mautrix-whatsapp is 0.12.5: https://github.com/mautrix/whatsapp/releases/tag/v0.12.5
- the version was backported to stable: https://github.com/NixOS/nixpkgs/pull/443685

With the latest version, deprecated settings got removed in the latest mautrix-whatsapp and the config upgrade from this pr is now required. My bridge went down because of this. What I did to fix:
- move encryption and database settings to the new location
- add some additional encryption setting that was required
- either drop the database settings from the old location (set it to `null` as described above) or drop the module file from nixos stable and import the one from unstable

But it might also be that I have some other settings in my config that lead to this issue. Can you give me some more details, why you think the option is only in unstable?
