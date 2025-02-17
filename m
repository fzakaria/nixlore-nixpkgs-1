From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 20:21:33 +0000
Message-ID: <374647.rc1958743801@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.6c888f49110b@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.6c888f49110b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958743801
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/relay.nix b/nixos/modules/services/networking/firezone/relay.nix
> @@ -0,0 +1,202 @@
> [...]
> +          This file will be passed via systemd credentials, it should only be accessible
> +          by the root user.
> +        '';
> +      };
> +
> +      logLevel = mkOption {
> +        type = types.str;
> +        default = "firezone_relay=info,firezone_tunnel=info,connlib_shared=info,tunnel_state=info,phoenix_channel=info,snownet=info,str0m=info,warn";

```suggestion
        default = "info";
```

Shouldn't be very noise and much more succinct.
