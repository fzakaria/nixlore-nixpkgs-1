From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: palemoon-bin
Date: Mon, 14 Oct 2024 21:37:47 +0000
Message-ID: <348623.c2412384169@nixpkgs.nixlore.dev>
In-Reply-To: <348623@nixpkgs.nixlore.dev>
References: <348623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348623#issuecomment-2412384169
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your channel seems really outdated. We bumped away from 33.1.1 in mid-June, stable currently has 33.4.0.1 (unstable should too, but it seems like the channel hasn't received that bump yet).

Upstream does not keep downloads for old versions on their main download server forever. There is [an archive server for older Pale Moon releases](https://www.palemoon.org/archived.shtml), but I'm not sure if upstream would appreciate it if we add that as an automatic fallback download source:

![image](https://github.com/user-attachments/assets/305acbaa-b7c0-41cd-81b3-5171aee8af95)
![image](https://github.com/user-attachments/assets/4d1e2a42-ef05-40a6-abcb-b1f1ef0fd5a6)

I think the solution here is to update your channel so you can use the latest (and secure) Pale Moon version. If you *need* to use this old version, navigate the archive server to the `palemoon-33.1.1.linux-x86_64-gtk3.tar.xz` archive, copy the link, then run
```
nix-prefetch-url --unpack 'insert copied url here'
```

This will download the old version and register it in the store. `nix-shell -p palemoon-bin` will then use the already-downloaded content.
