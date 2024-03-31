From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 14:02:31 +0000
Message-ID: <296718.rc1545681558@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545653327@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545653327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545681558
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

Yes it does, but only permission denied / operation not permitted. I can reproduce it and copy it again, I looked into this yesterday I think, so don't have the exact error on hand. But there really wasn't anything else than operation not permitted :( That made me think if maybe the systemd service cannot chown files, but I was not able to figure out why that would be.
