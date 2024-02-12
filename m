From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Mon, 12 Feb 2024 13:23:15 +0000
Message-ID: <285177.rc1486175032@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1481784661@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1481784661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1486175032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/wrapper.nix b/pkgs/applications/graphics/krita/wrapper.nix
> @@ -0,0 +1,26 @@
> [...]
> +  name = "krita-${krita-unwrapped.version}";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  paths = [ krita-unwrapped ] ++ plugins;
> +
> +  postBuild = ''
> +    wrapProgram "$out/bin/krita" \

Can we somehow the combine the two wrappers into one and only compile it once? Similar how firefox does it.
