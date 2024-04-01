From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Mon, 01 Apr 2024 19:04:42 +0000
Message-ID: <296718.rc1546727693@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545653327@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545653327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1546727693
X-GitHub-Login: Rutherther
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

So there was actually a bug, since the group was created only if synapse is active, but it was used every time. I fixed this by including the group every time, even when synapse is deactivated. And synapse user is included in the service only if synapse is enabled.
