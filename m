From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Thu, 06 Jun 2024 11:43:00 +0000
Message-ID: <287593.rc1629363403@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.468bfcc48610@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.468bfcc48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1629363403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -0,0 +1,70 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.autobrr = {
> +      description = "Autobrr";
> +      after = [ "syslog.target" "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];

```suggestion
      after = [ "syslog.target" "network-online.target" ];
      wants = [ "network-online.target" ];
      wantedBy = [ "multi-user.target" ];
```
