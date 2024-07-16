From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Tue, 16 Jul 2024 19:01:19 +0000
Message-ID: <327184.rc1679932512@nixpkgs.nixlore.dev>
In-Reply-To: <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev> <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#discussion_r1679932512
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.goatcounter = {
> +      description = "Easy web analytics. No tracking of personal data.";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart =
> +          "${lib.getExe cfg.package} serve -listen ${cfg.address}:${toString cfg.port}" + lib.strings.optionalString cfg.proxy " -tls proxy";

```suggestion
        ExecStart = lib.escapeShellArgs ([
          (lib.getExe cfg.package)
          "serve"
          "-listen" 
          "${cfg.address}:${toString cfg.port}"
        ] ++ lib.strings.optionals cfg.proxy [
          "-tls" 
          "proxy"
        ]);
```
