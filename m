From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn: mark as broken on aarch64-linux
Date: Tue, 17 Sep 2024 15:44:59 +0000
Message-ID: <342568.rc1763479706@nixpkgs.nixlore.dev>
In-Reply-To: <342568.rc1763476842@nixpkgs.nixlore.dev>
References: <342568@nixpkgs.nixlore.dev> <342568.rc1763476842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342568#discussion_r1763479706
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
> @@ -157,5 +157,7 @@ in
>        license = licenses.bsd3;
>        maintainers = with maintainers; [connorbaker];
>        platforms = platforms.linux;
> +      # g++: error: unrecognized command-line option '-mf16c'
> +      broken = stdenv.hostPlatform.system == "aarch64-linux";

I went with @Aleksanaa's solution.
