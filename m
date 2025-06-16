From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapitano: init at 1.1.2
Date: Mon, 16 Jun 2025 14:27:58 +0000
Message-ID: <417133.rc2150155366@nixpkgs.nixlore.dev>
In-Reply-To: <417133.rc2149062799@nixpkgs.nixlore.dev>
References: <417133@nixpkgs.nixlore.dev> <417133.rc2149062799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417133#discussion_r2150155366
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapitano/package.nix b/pkgs/by-name/ka/kapitano/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    wrapProgram $out/bin/kapitano \
> +      --prefix PYTHONPATH : "${
> +        python3.withPackages (
> +          ps: with ps; [
> +            pygobject3
> +            pycairo
> +          ]
> +        )

Actually, I think it's easier to understand the code when it's separated
