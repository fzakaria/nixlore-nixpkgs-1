From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 02 Jun 2025 11:21:29 +0000
Message-ID: <412668.rc2120843764@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120843764
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,157 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      (lib.mkIf (cfg.env ? PORT) {
> +        assertion = cfg.port == cfg.env.PORT;
> +        message = "You cannot set services.librechat.port and services.librechat.env.PORT to different values.";
> +      })

I'm not even sure if what you wrote works, but this is how we usually do this (the `->` operator is a super cool way to say "given A, then B must also be true" and is used extensively in assertions like this)

```suggestion
      {
        assertion = cfg.env ? PORT -> cfg.port == cfg.env.PORT;
        message = "`services.librechat.port` and `services.librechat.env.PORT` must be set to equal values.";
      }
```
