From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Image repart improvements
Date: Sat, 30 Dec 2023 01:58:10 +0000
Message-ID: <277633.rc1438456996@nixpkgs.nixlore.dev>
In-Reply-To: <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
References: <277633@nixpkgs.nixlore.dev> <277633.patch.a34af9a9556e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277633#discussion_r1438456996
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -77,4 +96,13 @@ runCommand imageFile
> [...]
>      | tee repart-output.json
> +
> +  # Compression is implemented in the same derivation as opposed to in a
> +  # separate derivation to allow users to save disk space. Disk images are
> +  # already very space intensive so we want to allow users to mitigate this.
> +  if [ ${builtins.toString compression.enable} ]; then
> +    echo "Compressing image..."
> +    ${compressionCommand} ${imageFile}

I think we need to also compress all other `.raw` files generated when using `--split`
