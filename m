From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corteza: init at 2024.9.2
Date: Thu, 26 Jun 2025 03:01:37 +0000
Message-ID: <419513.rc2168002352@nixpkgs.nixlore.dev>
In-Reply-To: <419513.rc2166632256@nixpkgs.nixlore.dev>
References: <419513@nixpkgs.nixlore.dev> <419513.rc2166632256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419513#discussion_r2168002352
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corteza/package.nix b/pkgs/by-name/co/corteza/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +      mv $out/bin/corteza{,-server}
> +      cp -r provision .env.example ../{README.md,LICENSE,CONTRIBUTING.md,DCO} $out
> +      rm -f $out/provision/README.adoc $out/provision/update.sh
> +    '';
> +
> +    meta = meta // {
> +      mainProgram = "corteza-server";
> +      platforms = with lib.platforms; darwin ++ linux;

Upstream seems to only have darwin and linux binaries and I don't have machines to test other platforms.  We can enable this.
