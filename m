From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouch: 0.5.1 -> 0.6.1
Date: Mon, 21 Apr 2025 02:54:48 +0000
Message-ID: <399938.rc2051896973@nixpkgs.nixlore.dev>
In-Reply-To: <399938.patch.5187ecc76d79@nixpkgs.nixlore.dev>
References: <399938@nixpkgs.nixlore.dev> <399938.patch.5187ecc76d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399938#discussion_r2051896973
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
> @@ -5,43 +5,48 @@
> [...]
>  
>    buildFeatures = [ "zstd/pkg-config" ];
>  
> -  preCheck = ''
> -    substituteInPlace tests/ui.rs \
> -      --replace 'format!(r"/private{path}")' 'path.to_string()'
> -  '';
> +  LIBCLANG_PATH = "${libclang.lib}/lib";

Maybe instead of this and clang in `nativeBuildInputs` and `buildInputs` better use `rustPlatform.bindgenHook`? Like in my duplicate #400384 :)
