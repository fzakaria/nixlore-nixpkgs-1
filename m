From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pushlog: init at 0.3.1 (pkg+module)
Date: Sun, 01 Jun 2025 09:46:41 +0000
Message-ID: <412677.rc2118950980@nixpkgs.nixlore.dev>
In-Reply-To: <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev> <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677#discussion_r2118950980
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/pushlog.nix b/nixos/modules/services/logging/pushlog.nix
> @@ -0,0 +1,171 @@
> [...]
> +        after = [
> +          "network-online.target"
> +          "systemd-journald.service"
> +        ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig =
> +          {
> +            ExecStart = "${cfg.package}/bin/pushlog --config ${configFile}";

Use the specified mainProgram

```suggestion
            ExecStart = "${lib.getExe cfg.package} --config ${configFile}";
```
