From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-folder-size-exporter: init at 0.5.1
Date: Tue, 03 Sep 2024 17:17:03 +0000
Message-ID: <318540.rc1742414754@nixpkgs.nixlore.dev>
In-Reply-To: <318540.patch.86a1d10798cb@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev> <318540.patch.86a1d10798cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540#discussion_r1742414754
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix b/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix
> @@ -0,0 +1,84 @@
> [...]
> +      StateDirectory = cfg.directory.folder;
> +      WorkingDirectory = "${cfg.directory.root}/${cfg.directory.folder}";
> +      ExecStart = "${pkgs.writeShellScript "setup-cfg" ''
> +        ${pkgs.prometheus-folder-size-exporter}/bin/prometheus_folder_size_exporter \
> +          -p ${toString cfg.port} \
> +          -i ${settingsFile} \
> +          ${lib.optionalString (cfg.background > 0) "-b ${toString cfg.background}"} ${lib.optionalString cfg.verbose "-v"}
> +      ''}";

No need for the `writeShellScript` here
```suggestion
      ExecStart = "${lib.getExe pkgs.prometheus-folder-size-exporter} -p ${toString cfg.port} -i ${settingsFile} ${lib.optionalString (cfg.background > 0) "-b ${toString cfg.background}"} ${lib.optionalString cfg.verbose "-v"}";
```
