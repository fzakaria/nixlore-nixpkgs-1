From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 09 Apr 2024 15:58:05 +0000
Message-ID: <302136.rc1557905181@nixpkgs.nixlore.dev>
In-Reply-To: <302136.patch.bfad74e57c38@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.patch.bfad74e57c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1557905181
X-GitHub-Login: SuperSandro2000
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

This should also be done in the wrapper package
