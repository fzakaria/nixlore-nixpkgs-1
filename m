From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 10:41:33 +0000
Message-ID: <277459.rc1438552153@nixpkgs.nixlore.dev>
In-Reply-To: <277459.rc1438465330@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.rc1438465330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438552153
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +      export HOME=$(mktemp -d)
> +      yarn --offline run build
> +
> +      mkdir -p $out/dist
> +      cp -r dist/** $out/dist
> +    '';
> +
> +    distPhase = "true";

~~pardon me if I don't get it, but what is mean is, without `distPhase = "true";` mkyarnpackage won't produce `dist/` which is filled with frontend stuff like assets and index.html.~~

turns out there's something wrong with my script, going to use your suggestion now
