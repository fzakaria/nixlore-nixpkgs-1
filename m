From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 21 Nov 2024 12:21:40 +0000
Message-ID: <353651.rc1851959248@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1851959248
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,245 @@
> [...]
> +          In `services.conduwuit.settings.global`, `unix_socket_path` and `address` cannot be set at the
> +          same time.
> +          You can either listen on an IP address or a UNIX socket, but not both.
> +          Leave one of the two options unset or explicitly set them to `null`.
> +        '';
> +      }
> +    ];
> +

```suggestion 

  users = lib.mkIf (cfg.settings.global.unix_socket_path != null) {
    groups.conduwuit = {  };
    users.conduwuit = {
      group = "conduwuit";
      home = cfg.settings.global.database_path;
      useDefaultShell = true;
    };
  };
  
```
See discussion about `RuntimeDirectoryMode`
