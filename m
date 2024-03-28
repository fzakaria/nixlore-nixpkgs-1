From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Thu, 28 Mar 2024 20:37:39 +0000
Message-ID: <296718.rc1543619777@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540053630@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540053630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1543619777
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

Thank you for pointing out that redis uses multiple instances, I have tried to replicate something similar. I have also added assertions for the meta.mode, and also decided to add assertions for homeserver domain and address, since the bridge won't start without these, and I don't think we can configure default domain.
