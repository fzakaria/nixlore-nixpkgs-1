From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyseerr: add package option
Date: Thu, 04 Jul 2024 16:41:32 +0000
Message-ID: <276616.rc1665910447@nixpkgs.nixlore.dev>
In-Reply-To: <276616.patch.6b2623231e82@nixpkgs.nixlore.dev>
References: <276616@nixpkgs.nixlore.dev> <276616.patch.6b2623231e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276616#discussion_r1665910447
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
> @@ -32,10 +33,10 @@ in
> [...]
>          Type = "exec";
>          StateDirectory = "jellyseerr";
> -        WorkingDirectory = "${pkgs.jellyseerr}/libexec/jellyseerr/deps/jellyseerr";
> +        WorkingDirectory = "${cfg.package}/libexec/jellyseerr/deps/jellyseerr";
>          DynamicUser = true;
> -        ExecStart = "${pkgs.jellyseerr}/bin/jellyseerr";
> -        BindPaths = [ "/var/lib/jellyseerr/:${pkgs.jellyseerr}/libexec/jellyseerr/deps/jellyseerr/config/" ];
> +        ExecStart = "${cfg.package}/bin/jellyseerr";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
