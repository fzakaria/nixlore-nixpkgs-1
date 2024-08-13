From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 13 Aug 2024 22:32:27 +0000
Message-ID: <332752.rc1716023531@nixpkgs.nixlore.dev>
In-Reply-To: <332752.r2236730251@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.r2236730251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1716023531
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -88,7 +88,7 @@ in buildGoModule rec {
>    '';
>  
>    passthru = {
> -    data-compressed = lib.warn "gitea.passthru.data-compressed is deprecated. Use \"compressDrvWeb gitea.data\"." (compressDrvWeb gitea.data);
> +    data-compressed = lib.warn "gitea.passthru.data-compressed is deprecated. Use \"compressDrvWeb gitea.data\"." (compressDrvWeb gitea.data { });

When I run this on master, I get a bunch of `Permission denied` errors. This commit doesn't change that outcome.
