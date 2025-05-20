From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/orca: Make available to gdm greeter
Date: Tue, 20 May 2025 00:18:45 +0000
Message-ID: <408899.rc2096637619@nixpkgs.nixlore.dev>
In-Reply-To: <408899.patch.06b29e991b4a@nixpkgs.nixlore.dev>
References: <408899@nixpkgs.nixlore.dev> <408899.patch.06b29e991b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408899#discussion_r2096637619
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
> @@ -20,6 +20,7 @@ in
>  
>    config = mkIf cfg.enable {
>      environment.systemPackages = [ cfg.package ];
> +    systemd.services.display-manager.path = [ pkgs.orca ];

Shouldn't this be:

```suggestion
    systemd.services.display-manager.path = [ cfg.package ];
```

?
