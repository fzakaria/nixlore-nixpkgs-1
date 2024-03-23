From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: init at 0.7.1
Date: Sat, 23 Mar 2024 16:18:34 +0000
Message-ID: <289149.rc1536656528@nixpkgs.nixlore.dev>
In-Reply-To: <289149.patch.d0438109dbce@nixpkgs.nixlore.dev>
References: <289149@nixpkgs.nixlore.dev> <289149.patch.d0438109dbce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289149#discussion_r1536656528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -r target/release/bundle/"$tauriBundle"/*/data/usr "$out"
> +    desktop-file-edit \
> +      --set-comment "${modrinth-app-unwrapped.meta.description}" \

Changes to meta should not trigger rebuilds
