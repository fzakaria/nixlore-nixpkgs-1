From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 03 Jul 2024 00:44:21 +0000
Message-ID: <324127.rc1663335125@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663335125
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +      ls $out/dist
> +
> +      makeWrapper ${nodejs}/bin/node $out/bin/immich --add-flags $out/dist/index.js
> +
> +      runHook postInstall
> +    '';
> +
> +    meta = meta // { mainProgram = "immich"; };

```suggestion
    meta = {
      inherit (meta) description homepage license maintainers platforms;
      mainProgram = "immich";
    };
```

avoids issues like breaking `meta.position`
