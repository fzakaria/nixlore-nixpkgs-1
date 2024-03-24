From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Sun, 24 Mar 2024 22:37:42 +0000
Message-ID: <298737.rc1536926953@nixpkgs.nixlore.dev>
In-Reply-To: <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1536926953
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/scion/scion-control.nix b/nixos/modules/services/networking/scion/scion-control.nix
> @@ -0,0 +1,69 @@
> [...]
> +      description = "SCION Control Service";
> +      after = [ "network-online.target" "scion-dispatcher.service" ];
> +      wants = [ "network-online.target" "scion-dispatcher.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Group = if (config.services.scion.scion-dispatcher.enable == true) then "scion" else null;
> +        ExecStart = "${pkgs.scion}/bin/scion-control --config ${configFile}";

Since were defaulting to `config_dir=/etc/scion` in the default config I think itd be helpful to include `configFile` in `/etc/scion` vs referencing it from the /nix/store:

```
environment.etc."scion/scion-control.conf".source = confFile;
```
