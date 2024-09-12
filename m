From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 12 Sep 2024 16:19:57 +0000
Message-ID: <331150.c2346730273@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2346730273
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> In my case, this entry points to a path `/nix/store/w0xgba2xgipw1i3hppp8ndbrw5vv0z00-nexusmods-app-0.6.0/lib/nexusmods-app/NexusMods.App` .

It seems like it's pointing to the wrong binary, it should be pointing to the one inside `/bin/`.

> During bisect steps I also glanced over nexusmods-app source code and noticed that it has built-in .desktop generation functionality, that runs on app startup automatically. So it may be the case that correct desktop entry from build time is overridden with incorrect one during startup.

Maybe this is another thing we'll have to patch, it's worth investigating how it detects which path it puts in the desktop entries though
