From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 13:20:13 +0000
Message-ID: <296718.rc1545657136@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545653327@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545653327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545657136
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

Yes, `mautrix-meta-X`. I was just being lazy.

> it would be enough to change group owner

I guess it would but I tend to avoid this because you can only have one group owner. If you create a specific group for this data you can assign any number of readers. But I guess multiple readers is probably not necessary for this data.

> Any idea? I suppose it cannot be because mautrix-meta-X is not member of that group, can it?

Yeah maybe. I always struggle to remember how changing ownership works. Does `chown` log an error?
