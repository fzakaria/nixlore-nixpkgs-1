From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sun, 14 Apr 2024 17:49:21 +0000
Message-ID: <300051.rc1564838434@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545268506@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1564838434
X-GitHub-Login: HannesGitH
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

Thats a very nice starting point, thanks!

there is no 'nix-way' to add manifest to user installed browsers tho, right?

i think skipping the auto-install and going with your version will be the best way then.
