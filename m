From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Tue, 23 Jul 2024 17:42:26 +0000
Message-ID: <327184.rc1688464812@nixpkgs.nixlore.dev>
In-Reply-To: <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev> <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#discussion_r1688464812
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
> @@ -0,0 +1,78 @@
> [...]
> +        ExecStart = lib.escapeShellArgs (
> +          [
> +            (lib.getExe cfg.package)
> +            "serve"
> +            "-listen"
> +            "${cfg.address}:${toString cfg.port}"
> +          ]
> +          ++ lib.strings.optionalString cfg.proxy [

```suggestion
          ++ lib.optionals cfg.proxy [
```

to fix 
```
       … while evaluating one of the elements to concatenate
         at /nix/store/8aixvd4nlv6sn6vms2p443k0a1ww3mcx-source/nixos/modules/services/web-apps/goatcounter.nix:67:11:
           66|           ]
           67|           ++ cfg.extraArgs
             |           ^
           68|         );

       error: expected a list but found a string: ""
```

when `proxy` is `false`
