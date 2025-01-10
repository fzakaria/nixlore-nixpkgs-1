From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gx-nvim: init at 2025-01-07
Date: Fri, 10 Jan 2025 10:24:13 +0000
Message-ID: <372609.rc1910159207@nixpkgs.nixlore.dev>
In-Reply-To: <372609.rc1910100281@nixpkgs.nixlore.dev>
References: <372609@nixpkgs.nixlore.dev> <372609.rc1910100281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372609#discussion_r1910159207
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1168,6 +1169,16 @@ in
> [...]
>    };
>  
> +  gx-nvim = super.gx-nvim.overrideAttrs {
> +    patches = [ ./patches/gx-nvim/fix-paths.patch ];
> +
> +    postPatch = ''
> +      substituteInPlace lua/gx/init.lua --replace-fail '@xdg-open@' ${xdg-utils}/bin/xdg-open
> +    '';

I saw https://github.com/NixOS/nixpkgs/issues/237216 and https://github.com/NixOS/nixpkgs/pull/365440. They seem to suggest that we should avoid `substituteAll`?
