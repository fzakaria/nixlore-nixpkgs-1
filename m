From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sun, 14 Jul 2024 17:16:14 +0000
Message-ID: <323617.rc1677172824@nixpkgs.nixlore.dev>
In-Reply-To: <323617.patch.069f13578d83@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev> <323617.patch.069f13578d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#discussion_r1677172824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/siyuan.nix b/nixos/modules/services/web-apps/siyuan.nix
> @@ -0,0 +1,83 @@
> [...]
> +    in
> +    mkIf cfg.enable {
> +      systemd.services.siyuan = {
> +        description = "Siyuan Service";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "networking.target" ];
> +        serviceConfig = {
> +          ExecStart = lib.getExe startScript;

```suggestion
        script = ...;
        serviceConfig = {
```
Please inline the script
