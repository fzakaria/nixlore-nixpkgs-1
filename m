From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Tue, 07 May 2024 18:34:42 +0000
Message-ID: <274052.rc1592909035@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1592909035
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,278 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart = utils.escapeSystemdExecArgs ([
> +          (lib.getExe cfg.package)
> +          "--draupnir-config" configFile
> +        ] ++ lib.optionals (cfg.pantalaimon.enable && cfg.pantalaimon.passwordFile != null) [
> +          "--pantalaimon-password-path"
> +          "/run/credentials/draupnir.service/pantalaimon_password"

`man systemd.exec(5)` recommends using `${CREDENTIALS_DIRECTORY}` in `ExecStart=`.
```suggestion
          "\${CREDENTIALS_DIRECTORY}/pantalaimon_password"
```
