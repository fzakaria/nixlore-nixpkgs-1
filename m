From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Wed, 25 Sep 2024 15:52:22 +0000
Message-ID: <343204.c2374477598@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2374477598
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was wrong. With the merge of https://github.com/NixOS/nixpkgs/pull/343208, it seems that protonvpn is no longer working on master without updating protonvpn-gui as well.

I would advise in such situations to create a revert PR and ping in the original ones. Another one seems to got merged as well today. I'm currently not able to respond in short time.

---

I've got the info we only need to build `python-proton-vpn-local-agent` because if you look in their Cargo.toml file you see:
```
[dependencies]
local-agent-rs = { path = "../local_agent_rs" }
```

the local_agent_rs is included in the built-result. This said I updated my [branch](https://github.com/NixOS/nixpkgs/tree/tmp_protonvpn-lad) with this changes and added the new package to `protonvpn-gui` and `proton-vpn-network-manager` but it appears to me no difference without the package so there might be an issues with wrapping or something else that it's not finding/picking up the ".so"-file?

There seems to be no difference in putting the build-result in $out or $out/lib.

I've also asked here in matrix for help on this issue: https://matrix.to/#/!FBuJyWXTGcGtHTPphC:nixos.org/$Fl_LLhWapJS740g-yQKYZDOpzfIz2ah8XBazSylfqOA?via=nixos.org&via=matrix.org&via=envs.net
