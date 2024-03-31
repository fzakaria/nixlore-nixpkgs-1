From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 13:01:42 +0000
Message-ID: <296718.rc1545653327@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545653327
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,489 @@
> [...]
> +                > '${settingsFile cfg}.tmp'
> +              mv '${settingsFile cfg}.tmp' '${settingsFile cfg}'
> +            fi
> +
> +            umask $old_umask
> +          ''; #+ lib.optionalString config.services.matrix-synapse.enable ''
> +          #   chown mautrix-meta:matrix-synapse '${cfg.registrationFile}'
> +          # '';

The best way to do this is probably to create a separate group that both services can be added to. Then the file can be owned by mautrix-meta but readable by the group.
