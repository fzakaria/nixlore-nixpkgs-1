From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 15:01:01 +0000
Message-ID: <400351.c2888442670@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888442670
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with putting it with aliases is that aliases is used for too much. Ideally, aliases should only be actual aliases and not things which were removed/deprecated. My thinking with aliases is it'll be split into deprecated.nix and aliases.nix so it's easier to handle things. We're not ready for that yet and imo, variants don't qualify as aliases. And we don't disable variants by default yet until:

1. All variants are out of stage.nix
2. We can truly get nixpkgs to eval and work without calling to variants when it's disabled
