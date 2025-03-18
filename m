From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nbfc-linux: init
Date: Tue, 18 Mar 2025 11:36:06 +0000
Message-ID: <390869.rc2000846459@nixpkgs.nixlore.dev>
In-Reply-To: <390869.rc2000588968@nixpkgs.nixlore.dev>
References: <390869@nixpkgs.nixlore.dev> <390869.rc2000588968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390869#discussion_r2000846459
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nbfc-linux.nix b/nixos/modules/services/hardware/nbfc-linux.nix
> @@ -0,0 +1,61 @@
> [...]
> +    systemd.services.nbfc-linux = {
> +      enable = true;
> +      description = "NoteBook FanControl";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.Type = "simple";
> +      path = [ pkgs.kmod ];
> +      script = "${pkgs.nbfc-linux}/bin/nbfc_service --config-file /etc/nbfc-linux/config.json";
> +    };

we probably don't need to differ, but might have to go back to `environment.etc."nbfc-linux/config.json".source ...` stuff because the `nbfc` exe doesn't accept a `--config-file` flag. or would multiple commands in `ExecStartPre` be better?

e.g.
```ExecStartPre = "${lib.getExe pkgs.nbfc-linux} config --set '${cfg.configName}' && ${lib.getExe pkgs.nbfc-linux} wait-for-hwmon"```
