From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 18 Jul 2024 10:42:50 +0000
Message-ID: <316975.rc1682624241@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.6e9e75f7f221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1682624241
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,226 @@
> [...]
> +          Note that applications can bypass this option by setting an active
> +          runtime in a writable XDG_CONFIG_DIRS location like `~/.config`
> +        ''
> +        // {
> +          default = true;
> +        };
> +
> +      autoStart = mkEnableOption "start the service by default";

Nit: Using mkEnableOption means that the description for this will be "Enable start the service by default", which is wrong. Override the description:

```suggestion
      autoStart = mkEnableOption "start the service by default" // {
        description = "Start the service by default";
      };
```

Or, use `mkOption` with `types.bool`.
