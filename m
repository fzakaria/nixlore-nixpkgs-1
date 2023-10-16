From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kokkos: init at 4.1.00
Date: Mon, 16 Oct 2023 12:05:49 +0000
Message-ID: <261316.rc1360555431@nixpkgs.nixlore.dev>
In-Reply-To: <261316.patch.447551520b31@nixpkgs.nixlore.dev>
References: <261316@nixpkgs.nixlore.dev> <261316.patch.447551520b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261316#discussion_r1360555431
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kokkos/package.nix b/pkgs/by-name/ko/kokkos/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = true;
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = with lib; {
> +    description = "C++ Performance Portability Programming EcoSystem";
> +    homepage = "https://github.com/kokkos/kokkos";
> +    license = with licenses; [ asl20-llvm ];
> +    maintainers = with maintainers; [ Madouura ];

Set platforms to unix, and set broken to stdenv.isDarwin.
