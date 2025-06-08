From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sun, 08 Jun 2025 09:28:54 +0000
Message-ID: <412668.rc2134565713@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2134565713
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,159 @@
> [...]
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        LoadCredential = getLoadCredentialList;
> +      };
> +      script = # sh
> +        ''
> +          cd ${cfg.logDir}

This is problematic as the package currently also uses the current working directory to store user uploads and generated images. It would be possible to adapt the package patches to take these as environment variables instead, so we can have different log and data directories. We have to adapt the patches anyway as there is a remaining issue with image generation because we don't override the `public` directory, so I'll prepare a pull request for this.
