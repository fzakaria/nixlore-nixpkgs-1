From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 16:21:54 +0000
Message-ID: <296697.rc1617584489@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.86235525c0b4@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.86235525c0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617584489
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sharkey.nix b/nixos/modules/services/networking/sharkey.nix
> @@ -0,0 +1,70 @@
> [...]
> +    systemd.services.sharkey = {
> +      after = [ "network-online.target" "postgresql.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        ${pkgs.envsubst}/bin/envsubst -i "${configFile}" > /run/sharkey/default.yml
> +        cd ${pkgs.sharkey}/data
> +      '';
> +      serviceConfig = {

Is this running as root?
```suggestion
      serviceConfig = {
        User = "sharkey";
```
