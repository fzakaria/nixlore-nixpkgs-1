From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fan2go: init
Date: Fri, 07 Mar 2025 22:22:20 +0000
Message-ID: <387908.rc1985788006@nixpkgs.nixlore.dev>
In-Reply-To: <387908.patch.9a6f315cae08@nixpkgs.nixlore.dev>
References: <387908@nixpkgs.nixlore.dev> <387908.patch.9a6f315cae08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387908#discussion_r1985788006
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fan2go.nix b/nixos/modules/services/hardware/fan2go.nix
> @@ -0,0 +1,80 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.fan2go = {
> +      description = "fan2go daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/fan2go -c ${configFile}
> +        '';

```suggestion
        ExecStart = "${lib.getExe cfg.package} -c ${configFile}";
```
