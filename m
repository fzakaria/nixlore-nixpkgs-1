From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Wed, 20 Nov 2024 17:35:52 +0000
Message-ID: <353651.rc1850735038@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1850735038
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,245 @@
> [...]
> +        assertion = cfg.settings.global.unix_socket_path == null || cfg.settings.global.address == null;
> +        message = ''
> +          In `services.conduwuit.settings.global`, `unix_socket_path` and `address` cannot be set at the
> +          same time.
> +          You can either listen on an IP address or a UNIX socket, but not both.
> +          Leave one of the two options unset or explicitly set them to `null`.
> +        '';
> +      }

```suggestion
      }
      {
        assertion = config.systemd.services.conduwuit.serviceConfig.DynamicUser -> cfg.settings.global.database_path == "/var/lib/conduwuit";
        message = ''
          To change `services.conduwuit.settings.global.database_path` 
          `systemd.services.conduwuit.serviceConfig.DynamicUser` has to be disabled
        '';
      }
```

Move this to a assertion since there is no way to override a read only option.
