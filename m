From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Wed, 07 Feb 2024 17:26:31 +0000
Message-ID: <285177.rc1481838973@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1481784278@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1481784278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1481838973
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/wrapper.nix b/pkgs/applications/graphics/krita/wrapper.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  postBuild = ''
> +    wrapProgram "$out/bin/krita" \
> +      --set KRITA_PLUGIN_PATH "$out/lib/kritaplugins"
> +  '';
> +
> +  meta = krita-unwrapped.meta // {
> +    mainProgram = "krita";

`krita-unwrapped` does not set `mainProgram`, I should add it there and just inherit it here.
