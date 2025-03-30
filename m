From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/e-imzo: initialize module
Date: Sun, 30 Mar 2025 13:06:01 +0000
Message-ID: <393835.rc2020152204@nixpkgs.nixlore.dev>
In-Reply-To: <393835.patch.20396156cb81@nixpkgs.nixlore.dev>
References: <393835@nixpkgs.nixlore.dev> <393835.patch.20396156cb81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393835#discussion_r2020152204
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -0,0 +1,39 @@
> [...]
> +      wants = [ "network-online.target" "graphical.target" ];
> +      wantedBy = [ "default.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +        RestartSec = 1;
> +        ExecStart = "${cfg.package}/bin/e-imzo";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
Or `lib.getExe' cfg.package "e-imzo";` if the package does not define `meta.mainProgram`
