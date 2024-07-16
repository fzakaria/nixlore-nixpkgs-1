From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Tue, 16 Jul 2024 13:23:03 +0000
Message-ID: <326623.rc1679388737@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1676325712@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1676325712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1679388737
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,42 @@
> [...]
> -      cfg.package
> -    ];
> -  };
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.packages = [ cfg.package ];
>  
> +    system.activationScripts.openvpn3-admin-init-config = ''

If you can generate two json files with some default values, that could be a workaround to avoid running the `openvpn3-admin init-config` command.

* `log-service.json`
   ```
        {
             "journald" : true,
             "log_dbus_details" : true
        }
    ```
* `netcfg.json`
    ```
        {
             "systemd_resolved" : true
        }
    ```

You might consider if it's beneficial to also boost the default log level in the log service for your users.  The default is aiming for long-term production environment and doesn't log much details (`log-level 3`).  If you add `"log_level" : "6"` to the `log-service.json`, no log events will be filtered out by the log service.  If a VPN client config contains `verb 6`, you get all the debug details instantly.
