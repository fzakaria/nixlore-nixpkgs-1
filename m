From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: migrate from nodePackages
Date: Mon, 03 Feb 2025 21:54:41 +0000
Message-ID: <372221.rc1940082957@nixpkgs.nixlore.dev>
In-Reply-To: <372221.rc1940081513@nixpkgs.nixlore.dev>
References: <372221@nixpkgs.nixlore.dev> <372221.rc1940081513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372221#discussion_r1940082957
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  postInstall = ''
> +    echo "Creating symlink for eas-cli binary"
> +    mkdir -p $out/bin
> +    ln -sf $out/lib/node_modules/eas-cli-root/packages/eas-cli/bin/run $out/bin/eas
> +    chmod +x $out/bin/eas
> +  '';
> +
> +  meta = {

Note that this change needs the `finalAttrs` change mentioned above.
