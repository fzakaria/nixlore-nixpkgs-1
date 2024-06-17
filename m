From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flood: init
Date: Mon, 17 Jun 2024 18:48:23 +0000
Message-ID: <317530.rc1643299071@nixpkgs.nixlore.dev>
In-Reply-To: <317530.patch.1cfd74809b83@nixpkgs.nixlore.dev>
References: <317530@nixpkgs.nixlore.dev> <317530.patch.1cfd74809b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317530#discussion_r1643299071
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,115 @@
> [...]
> +          "${lib.getExe cfg.package}"
> +          "--host"
> +          cfg.host
> +          "--port"
> +          (toString cfg.port)
> +          "--rundir"
> +          cfg.runDir
> +        ] ++ cfg.extraArgs);

```suggestion
        ExecStart = utils.escapeSystemdExecArgs ([
          (lib.getExe cfg.package)
          "--host"
          cfg.host
          "--port"
          (toString cfg.port)
          "--rundir"
          cfg.runDir
        ] ++ cfg.extraArgs);
```

Make sure we properly escape the exec args.
