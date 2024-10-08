From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Tue, 08 Oct 2024 21:01:35 +0000
Message-ID: <347150.c2400814137@nixpkgs.nixlore.dev>
In-Reply-To: <347150@nixpkgs.nixlore.dev>
References: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150#issuecomment-2400814137
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would imagine that KiCad uses environment variables too, which you might be able to set to control its behavior. 

That is in fact how the default symbol, footprint, and template libraries are packaged in nixpkgs; their respective repos are cloned to the nix store and kicad is wrapped with `KICAD8_SYMBOL_DIR` and the other vars [set](https://github.com/NixOS/nixpkgs/blob/51aea27321d331ffd79d1d1e75d0f31e2e29f7e0/pkgs/applications/science/electronics/kicad/default.nix#L209) to those store paths respectively. I should probably be able to add to these vars or even `.override` kicad with the srcs parameter as explained [here](https://github.com/NixOS/nixpkgs/blob/51aea27321d331ffd79d1d1e75d0f31e2e29f7e0/pkgs/applications/science/electronics/kicad/default.nix#L46), but that's way overkill for what I want (quickly add some libraries without bothering with all that).

> I would suspect that whoever packaged this never actually used it in this version. 

We'll see what @evils says!
