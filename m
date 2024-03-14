From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Thu, 14 Mar 2024 16:31:30 +0000
Message-ID: <294923.rc1525177075@nixpkgs.nixlore.dev>
In-Reply-To: <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev> <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1525177075
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +      {
> +        assertion = (cfg.flake != null) -> !(lib.hasSuffix ".nix" cfg.flake);
> +        message = "nh.flake must be a directory, not a nix file";
> +      }
> +    ];
> +
> +    environment = lib.mkIf (cfg.enable) {

```suggestion
    environment = lib.mkIf cfg.enable {
```
`(cfg.enable)` useless parentheses
