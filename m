From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: fix netcfg.systemd_resolved option
Date: Sat, 26 Apr 2025 21:23:18 +0000
Message-ID: <396940.rc2061624575@nixpkgs.nixlore.dev>
In-Reply-To: <396940.patch.9dba89a9d0c8@nixpkgs.nixlore.dev>
References: <396940@nixpkgs.nixlore.dev> <396940.patch.9dba89a9d0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396940#discussion_r2061624575
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -109,7 +113,12 @@ in
> [...]
>        systemPackages = [ cfg.package ];
>        etc = {
> -        "openvpn3/netcfg.json".source = json.generate "netcfg.json" cfg.netcfg.settings;
> +        "openvpn3/netcfg.json".source = json.generate "netcfg.json" (
> +          let
> +            netcfg = cfg.netcfg.settings;
> +          in
> +          if netcfg.systemd_resolved then netcfg else builtins.removeAttrs netcfg [ "systemd_resolved" ]


```suggestion
          builtins.removeAttrs netcfg (optional !netcfg.systemd_resolved "systemd_resolved")
```
