From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 16:17:21 +0000
Message-ID: <296718.rc1545728544@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1541087251@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1541087251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545728544
X-GitHub-Login: Rutherther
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

I have asked tulir and `hs_token`, `as_token` are indeed regenerated every time registration is generated, even if they are already in the config. It was different for some other bridges, but now it's like this. `sender_localpart` is not used at all, it's irrelevant.

I am not sure if using generate registration is a good idea then. It always changes the config which can be unexpected.
