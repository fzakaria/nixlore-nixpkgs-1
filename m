From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ice: init at 2025.04.06
Date: Thu, 12 Jun 2025 08:47:26 +0000
Message-ID: <415799.rc2142086214@nixpkgs.nixlore.dev>
In-Reply-To: <415799.rc2140508172@nixpkgs.nixlore.dev>
References: <415799@nixpkgs.nixlore.dev> <415799.rc2140508172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415799#discussion_r2142086214
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    rm -rf others README.md .git*
> +
> +    mv default.yaml rime_ice_suggestion.yaml

This is the packaging approach used in the AUR. Due to this modification, users need to take a default.yaml from rime-data and merge it with rime-ice (manual symlinkJoin isn't required since both fcitx5 and ibus packaging provide the rimeDataPkgs parameter), or manually copy it to the user data directory. The advantage is that users can still use the default.yaml provided by rime-data to configure Rime, allowing rime-ice to be used modularly as an input schema. The drawback is that creating the default.yaml requires some additional steps.

I prefer to keeping this patch.
