From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Tue, 12 Nov 2024 18:45:40 +0000
Message-ID: <354032.rc1838602429@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc1837436765@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc1837436765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r1838602429
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
> @@ -39,8 +39,6 @@ in
>  
>      package = mkPackageOption pkgs "netbird-dashboard" { };
>  
> -    enableNginx = mkEnableOption "Nginx reverse-proxy to serve the dashboard";

I've thought about it a bit more and realized that people might want to host their own dashboard, without nginx, but using the `finalDRV` so we might need the option after all.
