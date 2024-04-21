From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: no root for wpa-supplicant
Date: Sun, 21 Apr 2024 14:25:04 +0000
Message-ID: <305722.c2068063664@nixpkgs.nixlore.dev>
In-Reply-To: <305722@nixpkgs.nixlore.dev>
References: <305722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305722#issuecomment-2068063664
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj thoughts on whether this change is desirable?

Of course it's desirable. Ideally no userspace service should run as root give that POSIX capabilities exist.
I would go even further and try to harder it as I'm doing in https://github.com/NixOS/nixpkgs/pull/276919 for dhcpcd.

> the patch is a bit gross

Nah, we're doing much worst with wpa_supplicant already. See the AllowAuxilliaryImperativeNetworks patch.

> wpa_cli fails when executed as root

This is strange... there must be something going on with the permissions on the wpa_supplcicant socket file.

> Would be nice if this was opt-in for now, if only because wpa_supplicant has all sorts of integrations (e.g. NetworkManager) that this might have broken.

Well, there's no hurry: this will certainly have to wait for the 24.05 branch off.
In any case, we would need someone to test Networkmanager because, AFAIK, it's unmaintained in NixOS and I've never used it.
