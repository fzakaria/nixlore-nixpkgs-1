From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Sat, 02 Dec 2023 22:37:05 +0000
Message-ID: <270950.rc1412888746@nixpkgs.nixlore.dev>
In-Reply-To: <270950.rc1412839479@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev> <270950.rc1412839479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1412888746
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkbootimage/package.nix b/pkgs/by-name/mk/mkbootimage/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    substituteInPlace Makefile --replace "git rev-parse --short HEAD" "echo nix"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 mkbootimage -t $out/bin
> +    runHook postInstall
> +  '';

yes but it's a convention we have and since the file should be touched anyways because of the other comment so we can also do this quick change.
