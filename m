From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 28 Mar 2024 00:15:27 +0000
Message-ID: <274052.rc1542172421@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1542172421
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/draupnir.nix b/nixos/tests/matrix/draupnir.nix
> @@ -0,0 +1,176 @@
> [...]
> +          pantalaimon = {
> +            enable = true;
> +            username = "draupnir";
> +            passwordFile = pkgs.writeText "password.txt" "draupnir-password";
> +            # otherwise draupnir tries to connect to ::1, which is not listened by pantalaimon
> +            options.listenAddress = "127.0.0.1";
> +          };
> +          managementRoom = "#moderators:homeserver";

```suggestion

          pantalaimon = {
            enable = true;
            username = "draupnir";
            passwordFile = pkgs.writeText "password.txt" "draupnir-password";
            options = {
              # otherwise draupnir tries to connect to ::1, which is not listened by pantalaimon
              listenAddress = "127.0.0.1";
              homeserverUrl = "http://homeserver:8448";
            };
          };
          settings.managementRoom = "#moderators:homeserver";
```
