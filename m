From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm-web: init at 4.0.2
Date: Wed, 14 Aug 2024 12:42:41 +0000
Message-ID: <334559.rc1716855836@nixpkgs.nixlore.dev>
In-Reply-To: <334559.patch.ef03964b9274@nixpkgs.nixlore.dev>
References: <334559@nixpkgs.nixlore.dev> <334559.patch.ef03964b9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334559#discussion_r1716855836
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ifm.nix b/nixos/modules/services/web-apps/ifm.nix
> @@ -55,24 +53,20 @@ in {
> [...]
> -
>        serviceConfig = {
>          DynamicUser = true;
>          User = "ifm";
>          StandardOutput = "journal";
>          BindPaths = "${cfg.dataDir}:/data";
>          PrivateTmp = true;
> +        ExecStart = "${lib.getExe pkgs.ifm-web} ${cfg.listenAddress} ${builtins.toString cfg.port} /data";

```suggestion
        ExecStart = "${lib.getExe pkgs.ifm-web} ${lib.escapeShellArg cfg.listenAddress} ${builtins.toString cfg.port} /data";
```
