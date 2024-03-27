From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 13:08:16 +0000
Message-ID: <296718.rc1541076372@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540053630@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540053630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1541076372
X-GitHub-Login: Rutherther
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

Do you have an idea on how to realize that? To my understanding since all the settings options are not defined precisely, only removing this option the default config from the bridge itself will be used. Maybe one approach would be to expose something like `services.mautrix-meta.mode` that would be required and would be propagated to settings as the default value. 

Since this bridge allows either instagram or Facebook, I agree that it would make sense to make it multi instance. But again, I am not sure about the best approach to this. Should there be an array for example? Or something like `services.mautrix-meta.instagram`, `mautrix-meta.facebook` where both will have the same configurafion options?
