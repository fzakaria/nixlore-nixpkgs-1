From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 17:58:28 +0000
Message-ID: <399627.rc2050941388@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2050941388
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,130 @@
> [...]
> +        ProtectHome = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"
> +          "~@resources"
> +        ];
> +        ExecStart = "${lib.getExe cfg.package} --config ${format.generate "livekit.json" cfg.settings}";

```suggestion
        ExecStart = utils.escapeSystemdExecArgs ([
          (lib.getExe cfg.package)
          "--config=${format.generate "livekit.json" cfg.settings"
        ] ++ cfg.extraArgs);
```

Use a list for the commandline and the proper escaping function. Additionally, we should provide an escape hatch for passing extra arguments to the commandline.
