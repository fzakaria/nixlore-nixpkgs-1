From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Mon, 18 Dec 2023 16:25:22 +0000
Message-ID: <266260.c1860962135@nixpkgs.nixlore.dev>
In-Reply-To: <266260@nixpkgs.nixlore.dev>
References: <266260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266260#issuecomment-1860962135
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I am facing a different issue here :/

After a bisect I found that it is caused by I accidentally removed `hardware.opengl.driSupport32Bit = true;`
This is [done automatically](https://github.com/NixOS/nixpkgs/blob/f61b7ce80fcc95be72c5c4fea19fba928072af8b/nixos/modules/programs/steam.nix#L115) in nixpkgs's `program.steam.enable = true;`, but since I installed Steam through home-manager...
