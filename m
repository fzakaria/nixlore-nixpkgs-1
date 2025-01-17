From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: add missing manual pages
Date: Fri, 17 Jan 2025 13:47:03 +0000
Message-ID: <363103.rc1920216915@nixpkgs.nixlore.dev>
In-Reply-To: <363103.patch.a560be1b5f47@nixpkgs.nixlore.dev>
References: <363103@nixpkgs.nixlore.dev> <363103.patch.a560be1b5f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363103#discussion_r1920216915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -240,11 +240,12 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.logrotate ];

```suggestion
    environment.systemPackages = [ (lib.getMan pkgs.logrotate) ];
```

not sure if we should od that or not
