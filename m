From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Wed, 01 Jan 2025 09:20:52 +0000
Message-ID: <365493.rc1900357199@nixpkgs.nixlore.dev>
In-Reply-To: <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.patch.3366b27e594b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1900357199
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/fluent-bit.nix b/nixos/modules/services/monitoring/fluent-bit.nix
> @@ -0,0 +1,109 @@
> [...]
> +        {
> +          DynamicUser = true;
> +          # See https://nixos.org/manual/nixos/stable#sec-logging.
> +          SupplementaryGroups = "systemd-journal";
> +          ExecStart = builtins.concatStringsSep " " [
> +            "${cfg.package}/bin/fluent-bit"
> +            "--config ${configurationFile}"
> +          ];

```suggestion
          ExecStart = builtins.concatStringsSep " " [
            (lib.getExe cfg.package)
            "--config ${configurationFile}"
          ];
```

Alternatively you can use `utils.escapeSystemdExecArgs` instead of `builtins.concatStringsSep`
