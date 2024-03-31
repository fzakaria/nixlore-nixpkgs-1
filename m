From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 17:02:47 +0000
Message-ID: <296718.rc1545737345@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545737345
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,491 @@
> [...]
> +                This value will get substituted into the configuration file as as token.
> +              '';
> +            };
> +
> +            serviceDependencies = lib.mkOption {
> +              type = lib.types.listOf lib.types.str;
> +              default =
> +                [ config.registrationServiceUnit ] ++

There is a race condition. `registrationServiceUnit` has to be changed to `oneshot` so systemd waits for it to end before starting the bridge (same applies for `wants`, `after` added to synapse).
