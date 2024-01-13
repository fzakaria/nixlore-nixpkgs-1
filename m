From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mesa-nvk
Date: Sat, 13 Jan 2024 00:45:17 +0000
Message-ID: <280326.c1890190109@nixpkgs.nixlore.dev>
In-Reply-To: <280326@nixpkgs.nixlore.dev>
References: <280326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280326#issuecomment-1890190109
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overriding the vulkanDrivers attribute similar to how is explained [on the wiki](https://nixos.wiki/wiki/Mesa) is likely your easiest option. And requires the least amount of rebuilding stuff.

i have a module that does this and uses mesa 24.0.0-rc1 [here](https://github.com/getchoo/flake/blob/5337ad881cf278292c0eb3b657b409e9135d2691/modules/nixos/features/nvk/default.nix). optionally setting `environment.sessionVariables.MESA_VK_VERSION_OVERRIDE` to `"1.3"` also helps with some compatibility issues, but i've found it still doesn't work at times - which is probably why this isn't officially advertised yet :p

with all that, i'm not sure a specific package is needed here. from https://github.com/NixOS/nixpkgs/pull/275620 onwards, users can override `vulkanDrivers` to add `nouveau-experimental` and set `hardware.opengl.package` in a few lines (i went a bit overboard with my rc build and replacing runtime dependencies, but they are far from necessary). it might be best for this issue to just track nvk's stability and help us decide when we should make it a default/officially support it
