From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuum: init at 0.23.1
Date: Sat, 23 Mar 2024 17:20:52 +0000
Message-ID: <296729.rc1536664734@nixpkgs.nixlore.dev>
In-Reply-To: <296729.patch.94d6d4e93a3c@nixpkgs.nixlore.dev>
References: <296729@nixpkgs.nixlore.dev> <296729.patch.94d6d4e93a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296729#discussion_r1536664734
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/docuum.nix b/nixos/modules/services/admin/docuum.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    systemd.services.docuum = {
> +      after = [ "docker.socket" ];
> +      requires = [ "docker.socket" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ config.virtualisation.docker.package ];
> +      serviceConfig = {
> +        ExecStart = "${getExe pkgs.docuum} ${utils.escapeSystemdExecArgs [ "--threshold" cfg.threshold ]}";

```suggestion
        ExecStart = utils.escapeSystemdExecArgs [
          (getExe pkgs.docuum)
          "--threshold" cfg.threshold
        ];
```
