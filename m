From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butterfly: init at 2.2.1
Date: Sun, 03 Nov 2024 09:28:56 +0000
Message-ID: <345582.rc1826939433@nixpkgs.nixlore.dev>
In-Reply-To: <345582.patch.260b34e1504d@nixpkgs.nixlore.dev>
References: <345582@nixpkgs.nixlore.dev> <345582.patch.260b34e1504d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345582#discussion_r1826939433
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    };
> +    dontUnpack = true;
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir $out
> +      tar xvf $src -C $out/
> +      runHook postInstall
> +    '';

missing `meta` field, especially `sourceProvenance` and `platforms`. Also why is this not built from source?
