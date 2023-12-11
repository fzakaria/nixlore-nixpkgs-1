From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgproxy, nixos/cgproxy: init at 0.20
Date: Mon, 11 Dec 2023 10:19:02 +0000
Message-ID: <273492.rc1422250204@nixpkgs.nixlore.dev>
In-Reply-To: <273492.patch.9f1722ba81b0@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev> <273492.patch.9f1722ba81b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492#discussion_r1422250204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgproxy/package.nix b/pkgs/by-name/cg/cgproxy/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  configurePhase = ''
> +    runHook preConfigure
> +    cmake .. -DCMAKE_INSTALL_PREFIX=$out \
> +             -DCMAKE_BUILD_TYPE=Release \
> +             -Dbuild_execsnoop_dl=ON \
> +             -Dbuild_static=OFF
> +    runHook postConfigure
> +  '';

Please use configureFlags
