From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgtv-ip-control: init at 4.3.0
Date: Sat, 02 Aug 2025 02:32:35 +0000
Message-ID: <421943.rc2249088341@nixpkgs.nixlore.dev>
In-Reply-To: <421943.patch.f7171c04b5a1@nixpkgs.nixlore.dev>
References: <421943@nixpkgs.nixlore.dev> <421943.patch.f7171c04b5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421943#discussion_r2249088341
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lg/lgtv-ip-control/package.nix b/pkgs/by-name/lg/lgtv-ip-control/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 bin/lgtv-ip-control.cjs $out/bin/lgtv-ip-control
> +    cp -r dist $out/dist
> +    cp -r node_modules $out/node_modules

Maybe `node_modules` should be in `$out/lib` instead?
