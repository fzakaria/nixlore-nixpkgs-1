From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.3.0
Date: Mon, 05 May 2025 19:17:52 +0000
Message-ID: <404423.rc2074040020@nixpkgs.nixlore.dev>
In-Reply-To: <404423.patch.9ef6ff7289b8@nixpkgs.nixlore.dev>
References: <404423@nixpkgs.nixlore.dev> <404423.patch.9ef6ff7289b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404423#discussion_r2074040020
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      --suffix PATH : "${lib.makeBinPath [ pnpm ]}" \
> +      --set NODE_PATH "$out/lib/node_modules:$out/lib/node_modules/ep_etherpad-lite/node_modules" \
> +      --set-default NODE_ENV production
> +    find $out/lib -xtype l -delete
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };

This will also update `pnpmDeps.hash`
```suggestion
  passthru.updateScript = nix-update-script { };
```
