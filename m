From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Sat, 02 Aug 2025 08:34:03 +0000
Message-ID: <421159.rc2249170264@nixpkgs.nixlore.dev>
In-Reply-To: <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2249170264
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  buildInputs = [
> +    fmt
> +    catch2
> +    cxxopts
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 $out/bin/proton-mail-export${stdenv.hostPlatform.extensions.library} -t $out/lib

Can we remove this dynamic library from `$out/bin`?
