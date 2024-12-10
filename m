From: "mitya57" <mitya57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpostal: Use real 1.1 release, add data files and enable tests
Date: Tue, 10 Dec 2024 19:51:03 +0000
Message-ID: <362841.rc1878738682@nixpkgs.nixlore.dev>
In-Reply-To: <362841.rc1878603616@nixpkgs.nixlore.dev>
References: <362841@nixpkgs.nixlore.dev> <362841.rc1878603616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362841#discussion_r1878738682
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpostal/package.nix b/pkgs/by-name/li/libpostal/package.nix
> @@ -1,34 +1,44 @@
> [...]
>  
>    configureFlags = [
>      "--disable-data-download"
>    ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "--disable-sse2" ];
>  
> +  postBuild = lib.optionalString withData ''
> +    mkdir -p $out/share/libpostal
> +    tar -C $out/share/libpostal -xvf ${assets-base}

Done, updated.
