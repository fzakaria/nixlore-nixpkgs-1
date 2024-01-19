From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] winePackages.{stable,unstable,staging}: * -> 9.0; winetricks: 20230212 -> 20240105
Date: Fri, 19 Jan 2024 18:28:55 +0000
Message-ID: <281905.c1900904052@nixpkgs.nixlore.dev>
In-Reply-To: <281905@nixpkgs.nixlore.dev>
References: <281905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1900904052
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no compile step or anything needed

It does need a few extra dependencies, though, which here are added only if the supportFlag `waylandSupport` is true.
Looking at the code, it is enabled only with `wine-wayland`, which is an old fork of Wine. This means that it's disabled on regular Wine (`full` supportFlags don't enable it).

(Thinking about it, is there any point on still having `wine-wayland`?)
