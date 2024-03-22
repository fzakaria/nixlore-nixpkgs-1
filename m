From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option to disable install kde store/installing addons
Date: Fri, 22 Mar 2024 23:02:47 +0000
Message-ID: <298031.c2016060000@nixpkgs.nixlore.dev>
In-Reply-To: <298031@nixpkgs.nixlore.dev>
References: <298031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298031#issuecomment-2016060000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to have some option like `services.desktopManager.plasma6.installAddonsFromStore = false` or similar.

That would also just map to
```
environment.etc."xdg/kdeglobals".text = ''
[KDE Action Restrictions][$i]
ghns=false
'';
```
, right?

Since KDE settings are notorious hard to do declaratively and often change or applications want to write to the files, I think going this route could easily become a maintenance trap. I think since installing custom things is a conscious step and kde always displays a banner we don't need to add more.
