From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Mon, 02 Jun 2025 19:36:59 +0000
Message-ID: <399266.c2932186048@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-2932186048
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This module effectively "creates" the user/group using `DynamicUser` when user/group is `overseerr` (I say "creates" as `DynamicUser` only allocates the UID/GID whilst the service is running).
> 
> [RFC 0052](https://github.com/NixOS/rfcs/blob/c655bdaab40f7a467f75dbb5af4325d991874e44/rfcs/0052-dynamic-ids.md) recommends using `DynamicUser` where possible (it works well here as Overseerr's state is self-contained).

Right, but it doesn't work if I e.g. change just the group. It will not create the user, unlike the modules for e.g. radarr or sonarr

I'm guessing it's because those need to access external files, which is not relevant here. Just somethign that tripped me up when I set the group and actication failed.
