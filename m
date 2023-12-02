From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Sat, 02 Dec 2023 20:49:34 +0000
Message-ID: <270950.rc1412871553@nixpkgs.nixlore.dev>
In-Reply-To: <270950.rc1412839479@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev> <270950.rc1412839479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1412871553
X-GitHub-Login: AndersonTorres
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

Nitpick
