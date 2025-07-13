From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rollo-x1038: init at 1.8.4
Date: Sun, 13 Jul 2025 18:51:30 +0000
Message-ID: <424852.rc2203492581@nixpkgs.nixlore.dev>
In-Reply-To: <424852.rc2203489592@nixpkgs.nixlore.dev>
References: <424852@nixpkgs.nixlore.dev> <424852.rc2203489592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424852#discussion_r2203492581
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-x1038/package.nix b/pkgs/by-name/ro/rollo-x1038/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 rastertorollo -t $out/lib/cups/filter
> +    install -Dm644 rollo-x1038.ppd -t $out/share/cups/model
> +
> +    runHook postInstall
> +  '';

Now the original `make install` target works properly (initially it wanted to create new dirs inside `cups`, and `./configure` doesn't have an option for that)
