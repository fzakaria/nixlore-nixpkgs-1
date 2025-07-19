From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optolith: init at 1.5.2
Date: Sat, 19 Jul 2025 15:18:00 +0000
Message-ID: <423788.rc2217345445@nixpkgs.nixlore.dev>
In-Reply-To: <423788.patch.8c4fb4cd2ec1@nixpkgs.nixlore.dev>
References: <423788@nixpkgs.nixlore.dev> <423788.patch.8c4fb4cd2ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423788#discussion_r2217345445
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optolith/package.nix b/pkgs/by-name/op/optolith/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +  preferLocalBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/optolith
> +    cp -rf . $out/opt/optolith

`-f` should be unnecessary; I'd recommend removing it.
