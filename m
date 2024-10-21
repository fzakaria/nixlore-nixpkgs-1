From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.tun2socks: init module
Date: Mon, 21 Oct 2024 14:48:07 +0000
Message-ID: <348055.rc1808974343@nixpkgs.nixlore.dev>
In-Reply-To: <348055.patch.7a44ed332ece@nixpkgs.nixlore.dev>
References: <348055@nixpkgs.nixlore.dev> <348055.patch.7a44ed332ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348055#discussion_r1808974343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tun2socks.nix b/nixos/modules/services/networking/tun2socks.nix
> @@ -0,0 +1,105 @@
> [...]
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Type = "simple";
> +        ExecStart = "${getBin cfg.package}/bin/tun2socks -config ${cfg.configFile}";

```suggestion
        ExecStart = "${lib.getExe getBin cfg.package} -config ${cfg.configFile}";
```
