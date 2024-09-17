From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Tue, 17 Sep 2024 07:19:13 +0000
Message-ID: <337451.rc1762526387@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1762080318@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1762080318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1762526387
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    scala-cli
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp instant-scala $out/bin/instant-scala
> +    chmod +x $out/bin/instant-scala

Bot-wxt1221 is right, use `install -Dm755 instant-scala -t $out/bin` instead.
