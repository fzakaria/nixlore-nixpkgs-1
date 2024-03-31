From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 16:37:23 +0000
Message-ID: <296718.rc1545732807@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1541087251@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1541087251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545732807
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +        umask 0177
> +        ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
> +          | .[0].appservice.hs_token = .[1].hs_token
> +          | .[0]' '${settingsFile}' '${registrationFile}' \
> +          > '${settingsFile}.tmp'
> +        mv '${settingsFile}.tmp' '${settingsFile}'
> +        umask $old_umask

> I am not sure if using generate registration is a good idea then. It always changes the config which can be unexpected.

What do you mean by this? I described saving the `hs_token` and `as_token` so I don't think it should be an issue if they are regenerated in the base step, because then they will be overwritten with the saved or user-configured values.

> What do you think about this?

I'm not 100% sure what you are describing. Are you saying just replace the built-in registration with our own script? Then extract the `{as,hs}_token` values and sub them into the config? I think that would work well.
