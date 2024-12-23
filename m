From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 05:26:00 +0000
Message-ID: <367113.r2519913242@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#pullrequestreview-2519913242
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tag attribute is not parsed properly.

@fufexan this started occuring after update to 0.46.0, could you take a look?
This is giving me warnings when a plugin for example pyprland fetches `hyprctl version -j`.

```bash

❯  nix shell github:nixos/nixpkgs/refs/pull/367113/merge#hyprland                      

  ~ 
❯  hyprctl version -j
{
    "branch": "",
    "commit": "71dc9f6128b8d2e382b2a574d2d5f15e2d907f3a",
    "version": "0.46.0",
    "dirty": false,
    "commit_message": "",
    "commit_date": "2024-12-19",
    "tag": "@TAG@",
    "commits": "5573",
    "buildAquamarine": "0.5.1",
    "buildHyprlang": "0.6.0",
    "buildHyprutils": "0.2.6",
    "buildHyprcursor": "0.1.10",
    "buildHyprgraphics": "0.1.1",
    "flags": ["debug"]
}
```
