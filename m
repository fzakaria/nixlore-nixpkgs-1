From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Mon, 27 Nov 2023 16:23:06 +0000
Message-ID: <261378.rc1406422081@nixpkgs.nixlore.dev>
In-Reply-To: <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.patch.b034425636a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1406422081
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,78 @@
> [...]
> +      "amd_pstate=active"
> +    ];
> +
> +    environment.etc."auto-epp.conf".source = format.generate "auto-epp.conf" cfg.settings;
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.services.auto-epp = {
> +      after = [ "multi-user.target" ];

```suggestion
      after = [ "multi-user.target" ];
      wantedBy  = [ "multi-user.target" ];
```
