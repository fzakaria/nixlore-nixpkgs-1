From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 10:15:42 +0000
Message-ID: <264087.rc1375408047@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1375408047
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +  config = mkIf cfg.enable {
> +    services.avahi.enable = true;
> +
> +    systemd.services.matter-server = {
> +      after = [
> +        "network-online.target"
> +        "avahi-daemon.target"
> +      ];

```suggestion
      after = [
        "network-online.target"
        "avahi-daemon.target"
      ];
      wants = [
        "network-online.target"
        "avahi-daemon.target"
      ];
```

Will be required once `multi-user.target` does not want `network-online.target` anymore. so let's set this up correctly now.
