From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Sun, 14 Jan 2024 10:28:05 +0000
Message-ID: <280767.c1890911150@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-1890911150
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also note that nodes are just NPM packages that can be packaged as part of `nodePackages` in Nixpkgs, and if they were this would mean you could easily include them in a list. 

So if you can put https://flows.nodered.org/node/node-red-contrib-modbus into `nodePackages` I can make a module option for node-red that looks like
```nix
{
  services.node-red = {
    enable = true;
    nodes = [  nodePackages.node-red-contrib-modbus ];
  };
}
```
I prefer the dream2nix approach described above though, so I don't think I'll spend any time on this since what I've described above is easy to implement in your own system.  Maintaining the node-red nodes as part of nodePackages in Nixpkgs will likely be a maintenance burden compared to calling a single dream2nix function in your own system flake.
