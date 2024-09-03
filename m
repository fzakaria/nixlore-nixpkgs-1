From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.factorio: fix escapeShellArg
Date: Tue, 03 Sep 2024 20:06:08 +0000
Message-ID: <339115.c2327340742@nixpkgs.nixlore.dev>
In-Reply-To: <339115@nixpkgs.nixlore.dev>
References: <339115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339115#issuecomment-2327340742
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-shell -p nixpkgs-review --run "nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/339115"`
> 
> when I try to run this it only builds disko, might have to do with it being a draft, but i assume that this should be the fix regardless

This is a NixOS module, not a package, so that's expected. `disko` builds because it takes a dependency on everything in `nixos` (indirectly, through `nixos-install-tools`)
