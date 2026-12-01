From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Tue, 01 Dec 2026 17:50:47 +0000
Message-ID: <405028.rc4758457105@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.3cd419894d8b@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.3cd419894d8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4758457105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libyapi/package.nix b/pkgs/by-name/li/libyapi/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 libyapi.so.* -t $out/lib
> +    ln -s $(basename $out/lib/libyapi.so.*) $out/lib/libyapi.so
> +    install -Dm644 ../yapi.h ../ydef.h ../yversion.h -t $out/include/yapi
> +
> +    runHook postInstall
> +  '';

I think it would be better if we add that one line to cmake
