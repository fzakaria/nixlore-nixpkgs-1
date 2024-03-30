From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 10:30:02 +0000
Message-ID: <300051.rc1545268506@nixpkgs.nixlore.dev>
In-Reply-To: <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545268506
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/package.nix b/pkgs/by-name/vd/vdhcoapp/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mkdir -p $out/opt/vdhcoapp
> +
> +    cp -r . "$out/opt/vdhcoapp"
> +
> +    makeWrapper ${nodejs}/bin/node $out/bin/vdhcoapp \
> +      --add-flags $out/opt/vdhcoapp/src/main.js
> +    runHook postInstall
> +  '';

How to we install the native messaging hosts files, so that we can use it in combination with the browser? Afaik you will have to install them manually atm, which does not feel very user friendly for nixos users
