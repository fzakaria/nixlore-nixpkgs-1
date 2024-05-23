From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruler: refactor
Date: Thu, 23 May 2024 00:15:15 +0000
Message-ID: <312388.rc1610806467@nixpkgs.nixlore.dev>
In-Reply-To: <312388.rc1604522355@nixpkgs.nixlore.dev>
References: <312388@nixpkgs.nixlore.dev> <312388.rc1604522355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312388#discussion_r1610806467
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ruler/default.nix b/pkgs/tools/security/ruler/default.nix
> @@ -9,17 +10,24 @@ buildGoModule rec {
> [...]
> +
>    meta = with lib; {
>      description = "Tool to abuse Exchange services";
>      homepage = "https://github.com/sensepost/ruler";
> +    changelog = "https://github.com/sensepost/ruler/releases/tag/${version}";
>      license = with licenses; [ cc-by-nc-40 ];
>      maintainers = with maintainers; [ fab ];
> +    mainProgram = "ruler";

Those change looks like something that should be done tree-wide and not on a per-package base.
