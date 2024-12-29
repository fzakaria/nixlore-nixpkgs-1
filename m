From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Sun, 29 Dec 2024 22:21:09 +0000
Message-ID: <356098.rc1899201100@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1899201100
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,166 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.crproxy = {
> +      wantedBy = [ "network-online.target" ];
> +      serviceConfig = {
> +        RestartSec = 5;
> +        ExecStart = concatStringsSep " " concatLists [
> +          [
> +            "${cfg.package}/bin/crproxy"

```suggestion
            (lib.getExe cfg.package)
```
