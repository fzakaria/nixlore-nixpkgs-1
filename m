From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 09 Dec 2024 02:54:24 +0000
Message-ID: <362907.rc1875205361@nixpkgs.nixlore.dev>
In-Reply-To: <362907.rc1875121275@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev> <362907.rc1875121275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#discussion_r1875205361
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-public-proxy/package.nix b/pkgs/by-name/im/immich-public-proxy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  inherit pname version;
> +  src = "${repo}/app";
> +
> +  npmDepsHash = "sha256-dEdEonVS+NFfov+w/wupTtc55ww9zx61n4qFM29mcUY=";
> +
> +  # patch in absolute nix store paths so the process doesn't need to cwd in $out
> +  postInstall = ''
> +    sed -i "/const app =/a // Set the views path to the nix output\napp.set('views', '$out/lib/node_modules/immich-public-proxy/views')" \

I had opted for `sed` because I needed to insert rather than replace, and I needed to insert newlines, which `substituteInPlace` didn't seem to respect when I used `"\n"`. It looks like I can use `substituteInPlace` by putting actual newlines in, which is... maybe still better than `sed`?
