From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 03:00:25 +0000
Message-ID: <275730.rc1458230155@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1458230155
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,86 @@
> [...]
> +    environment.etc."ctrld/ctrld.toml".source = settingsFormat.generate "ctrld.toml" cfg.settings;
> +
> +    systemd.services.ctrld = {
> +      description = "ctrld proxy client";
> +      startLimitIntervalSec = 5;
> +      startLimitBurst = 10;
> +      serviceConfig = {
> +        ExecStart = "${getExe cfg.package} start --config /etc/ctrld/ctrld.toml";

Maybe this could be moved straight into the `ExecStart` command?

```suggestion
    systemd.services.ctrld = {
      description = "ctrld proxy client";
      startLimitIntervalSec = 5;
      startLimitBurst = 10;
      serviceConfig = {
        ExecStart = "${getExe cfg.package} start --config ${settingsFormat.generate "ctrld.toml" cfg.settings};
```
