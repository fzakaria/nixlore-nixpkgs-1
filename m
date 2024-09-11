From: "chaosbiber" <chaosbiber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Wed, 11 Sep 2024 12:24:01 +0000
Message-ID: <340196.c2343524476@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2343524476
X-GitHub-Login: chaosbiber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same problem with some electron-based apps from nixos-unstable and rarely find hints to similar problems (like [this](https://github.com/NixOS/nixpkgs/issues/339520#issuecomment-2334526074)).

I have encountered the same problem with: morgen, obsidian and todoist-electron about a week ago. Switched back to stable for them and they keep working.

In common or maybe relevant:
- stable mixed with unstable channels (?)
  (I have most packages from stable with `linuxPackages_latest` but the mentioned packages from unstable)
- electron-based apps
- AMD GPU (possibly especially Radeon 7x0M, mine is 760M)

Common error message:
```
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
```
Followed by (depending on your shell)
```
zsh: segmentation fault (core dumped)
```

I'm not sure where to report this cause I'm not sure if it's related to an upstream electron issue (chrome had related issues recently) or one of the circumstances, or all of them and I am waiting for an electron update in unstable to see if it is fixed by then.

Edit: might be gpu- and libva-related. [Github issue search](https://github.com/search?q=%22Cannot+find+target+for+triple+amdgcn--%22&type=issues) finds chrome, signal, visual studio code startup-, and jellyfin encoding issues. But not a lot.
