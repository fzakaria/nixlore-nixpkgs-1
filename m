From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Sun, 20 Apr 2025 16:38:27 +0000
Message-ID: <383670.c2817247486@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2817247486
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't know if it helps, but I made a flake that allows multiple luanti servers. https://github.com/lomenzel/nix-luanti . It's far from perfect but it covers my use case. As I am not very experienced in nix especially the nixpkgs repo it most likely is not directly upstramable but you might take inspiration from that or give me feedback how to make it in a way that it can be included in nixpkgs

I'm by no means an experienced nix developer as well, far from it. Just looking at your flake it seems way more polished and complete than [what I have](https://github.com/Yeshey/nixOS-Config/blob/39699111feef4b6c10b3b2744df74e2d37c438b1/modules/nixos/toHost/mineclonia/minecloniaNixpkgsModule.nix) ahahah, using the new pipe operator, and the way you're pulling the game and mod packages.
I think I'll go ahead with a PR to nixpkgs to address the following problems:
- add `openFirewall` option
- allow multiple instances of minetest servers
- choose the `package` to use for each isntance
- rename to luanti
- Use these systemd options instead of creating a minetest user:
   ```nix
   serviceConfig = {
      DynamicUser = true;
      StateDirectory = "minetest-${name}";
    };
  ``` 
But in my personal config I'll likely change to use your flake 🙃
