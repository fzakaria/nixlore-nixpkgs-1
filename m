From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: make package option nullable
Date: Sun, 11 Aug 2024 13:23:32 +0000
Message-ID: <333685.rc1712986619@nixpkgs.nixlore.dev>
In-Reply-To: <333685.rc1712744605@nixpkgs.nixlore.dev>
References: <333685@nixpkgs.nixlore.dev> <333685.rc1712744605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333685#discussion_r1712986619
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -122,7 +122,7 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = lib.optional (cfg.package != null) cfg.package;

> Yes most probably but, the style is not the point here.

I know it wasn't. Just something I felt the need to point out.
