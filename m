From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faad2: 2.10.1 -> 2.11.0
Date: Tue, 14 Nov 2023 10:23:50 +0000
Message-ID: <266891.rc1392350375@nixpkgs.nixlore.dev>
In-Reply-To: <266891.rc1392306360@nixpkgs.nixlore.dev>
References: <266891@nixpkgs.nixlore.dev> <266891.rc1392306360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266891#discussion_r1392350375
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/faad2/default.nix b/pkgs/development/libraries/faad2/default.nix
> @@ -13,19 +13,42 @@
> [...]
> +  ];
>  
> -  nativeBuildInputs = [ autoreconfHook ];
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [

I mean, could `cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ]` be enough? since makeStaticLibraries would override it?

( Anyways, merging since I was just genuinely curious, because I saw both approaches (explicit & implicit) being used in Nixpkgs )
