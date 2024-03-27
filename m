From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 13:13:47 +0000
Message-ID: <296718.rc1541084536@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540053630@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540053630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1541084536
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

> Maybe one approach would be to expose something like services.mautrix-meta.mode that would be required and would be propagated to settings as the default value

I would probably just add an assertion. That way something needs to be configured in Nix. Another option may to be to do something like what Tor does and define NixOS options for a subset of `settings`. This allows validation and improves docs for common settings. You can then say that this value is required.
