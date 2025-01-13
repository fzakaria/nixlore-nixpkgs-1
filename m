From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zwave-js-ui: init at 9.27.8; nixos/zwave-js-ui: init module
Date: Mon, 13 Jan 2025 17:20:34 +0000
Message-ID: <336623.rc1913542772@nixpkgs.nixlore.dev>
In-Reply-To: <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev> <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623#discussion_r1913542772
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
> @@ -0,0 +1,105 @@
> [...]
> +        ZWAVEJS_EXTERNAL_CONFIG = "%S/zwave-js-ui/.config-db";
> +      } // cfg.settings;
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/zwave-js-ui";
> +        RuntimeDirectory = "zwave-js-ui";
> +        StateDirectory = "zwave-js-ui";
> +        RootDirectory = "/run/zwave-js-ui";

```suggestion
        RootDirectory = "%t/zwave-js-ui";
```
