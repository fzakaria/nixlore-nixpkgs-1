From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpostal: Use real 1.1 release, add data files and enable tests
Date: Tue, 10 Dec 2024 18:16:36 +0000
Message-ID: <362841.rc1878603616@nixpkgs.nixlore.dev>
In-Reply-To: <362841.patch.ea1978d5438c@nixpkgs.nixlore.dev>
References: <362841@nixpkgs.nixlore.dev> <362841.patch.ea1978d5438c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362841#discussion_r1878603616
X-GitHub-Login: Thra11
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

The other PR used `fetchzip` instead of `fetchurl` for the data assets, and then simply symlinked them into the libpostal output.

It's not a big deal, but I think that might result save a bit of space if libpostal gets updated or otherwise modified but the data doesn't (which is fairly likely: the data is basically a fixed-output derivation, so it should only change if its version changes, which doesn't happen often: it's still on v1.0.0. By contrast, libpostal will be rebuilt whenever it or its dependencies change). So for example, if we have two builds of libpostal using the same data assets, this scheme using fetchurl and tar will copy the data into each libpostal output and possibly garbage-collect and re-download the original tarballs each time, whereas using fetchzip and symlinking should result in both libpostal outputs depending on the same data asset outputs.

`nix store optimise` should be able to deduplicate the data, but unless there's a good reason not to, it's probably better not to duplicate it in the first place.
