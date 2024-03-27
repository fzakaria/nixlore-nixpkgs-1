From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 13:30:13 +0000
Message-ID: <296718.rc1541117438@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540053630@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540053630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1541117438
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +            hostname = "0.0.0.0";
> +            port = 29319;
> +            address = "http://localhost:${toString cfg.settings.appservice.port}";
> +          };
> +
> +          meta = {
> +            mode = "instagram";

> I agree that it would make sense to make it multi instance. But again, I am not sure about the best approach to this.

I think I would take a look at the nixos Redis module. It allows configuring any number of instances. This is probably a bit overkill for this since you would probably want at most 1 Instagram and 1 Facebook messenger instance but once you have 2 supporting an arbitrary number is pretty easy.

Maybe we can even preconfigure something like `services.mautrix-meta.instance.facebook` for messenger (change default bot name and stuff) and `services.mautrix-meta.instance.instagram` for Instagram. Then all the user needs to do for the common case is `services.mautrix-meta.instance.facebook.enable = true`. However if they have more complex needs they can define their own instances (instead of or in addition to the preconfigured ones).
