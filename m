From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Fri, 20 Oct 2023 18:15:09 +0000
Message-ID: <262347.rc1367358674@nixpkgs.nixlore.dev>
In-Reply-To: <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.patch.3132ba6cdaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367358674
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,251 @@
> [...]
> +      };
> +
> +      socketActivation = lib.mkEnableOption (
> +        lib.mdDoc ''
> +          Use socket-activation to start incus.service. Enabling this option
> +          will stop the service from starting automatically on boot.
> +        ''
> +      );

Have a look at the implementation of `mkEnableOption`: https://github.com/NixOS/nixpkgs/blob/c5ada8b4ca8975d380020a085425a2cc7bbbb300/lib/options.nix#L98C5-L98C5

It automatically prepends *Whether to enable* to your string, which would make this become *Whether to enable Use socket-activation to start ....*
