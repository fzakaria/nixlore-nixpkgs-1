From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 09 Apr 2024 17:48:28 +0000
Message-ID: <302136.rc1558079963@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557905181@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557905181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1558079963
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  postInstall = ''
> +    rm -R $out/storage $out/bootstrap/cache
> +    ln -s ${dataDir}/storage $out/storage
> +    ln -s ${dataDir}/cache $out/bootstrap/cache
> +    cat <<EOF > $out/.env
> +      ${firefly-iii-env}
> +    EOF

Whie the env file is easily moved into the module, I'm less sure about how to go about moving the storage and cache symlink directories to a wrapper package. `symlinkJoin` would lead to a million different symlinks given the sheer number of packages in the `vendor` directory. Should I just copy the unwrapped package wholesale?
