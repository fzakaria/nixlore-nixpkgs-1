From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 19 Oct 2025 15:58:26 +0000
Message-ID: <424188.rc2443375908@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2443375908
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,170 @@
> [...]
> +        environment = cfg.environment;
> +        serviceConfig = {
> +          Type = "simple";
> +          ExecStart = "${getExe cfg.package} --config-file ${settingsFormat.generate "config.toml" cfg.settings}";
> +          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +          StateDirectory = mkIf (cfg.dataDir == "/var/lib/rustical") "rustical";
> +          User = cfg.user;
> +          Group = cfg.group;

This service seems to work fine without an explicit system user

```suggestion
  };

  config = mkIf cfg.enable {
    services.rustical.settings = {
      # We assume dataDir is used, so we require this value,
      # therefore no mkDefault
      data_store.sqlite.db_url = "${cfg.dataDir}/db.sqlite3";
      http.host = mkDefault "0.0.0.0";
      frontend = {
        enabled = mkDefault true;
        allow_password_login = mkDefault true;
      };
      tracing.opentelemetry = mkDefault false;
      dav_push.enabled = mkDefault true;
      nextcloud_login.enabled = mkDefault true;
    };

    networking.firewall = mkIf cfg.openFirewall {
      allowedTCPPorts = [ cfg.settings.http.port ];
    };

    systemd = {
      services.rustical = {
        description = "A CalDAV/CardDAV server";
        after = [ "network.target" ];
        wantedBy = [ "multi-user.target" ];
        environment = cfg.environment;
        serviceConfig = {
          Type = "simple";
          ExecStart = "${getExe cfg.package} --config-file ${settingsFormat.generate "config.toml" cfg.settings}";
          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
          StateDirectory = mkIf (cfg.dataDir == "/var/lib/rustical") "rustical";
          DynamicUser = true;
          PrivateMounts = false;
          User = "rustical";
          Group = "rustical";
```
