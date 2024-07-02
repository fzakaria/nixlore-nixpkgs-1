From: "xeniarose" <xeniarose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra{,-bin}: desktop file fixes
Date: Tue, 02 Jul 2024 04:54:39 +0000
Message-ID: <323943.c2201920828@nixpkgs.nixlore.dev>
In-Reply-To: <323943@nixpkgs.nixlore.dev>
References: <323943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323943#issuecomment-2201920828
X-GitHub-Login: xeniarose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > StartupWMClass
> 
> Is this always needed or does it depend on the specific use? I have hardly seen this in other desktop entries

```
[nix-shell:.../nixpkgs]$ ag --nix startupwmclass | wc -l
74
```

```
[nix-shell:/nix/store]$ ag -G 'desktop$' startupwmclass | grep -Eo "/[^:]+" | sort -u | wc -l
24
```

applications that i have installed currently that use it include kicad, wezterm, some default KDE apps, firefox, and chromium. so it's not the most uncommon thing ever. hopefully that answers your question

if you have any alternative solution in mind, feel free to share and i can update the PR
