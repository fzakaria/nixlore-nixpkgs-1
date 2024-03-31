From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 15:56:56 +0000
Message-ID: <296718.rc1545724360@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545653415@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545653415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545724360
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,489 @@
> [...]
> +        };
> +          "${metaName name}" = {
> +            description = "Mautrix-Meta bridge - ${metaName name}";
> +            wantedBy = [ "multi-user.target" ];
> +            wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +            after = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +
> +            environment.HOME = fullDataDir cfg;

i've tested with postgresql and it doesn't seem needed. This was in mautrix-telegram with comment that it's needed when postgresql is used as the bridge tries to create something in HOME.
