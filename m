From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DRAFT: mesa: 24.0.5 -> 24.1.0-rc1
Date: Thu, 25 Apr 2024 10:43:31 +0000
Message-ID: <306738.rc1579262500@nixpkgs.nixlore.dev>
In-Reply-To: <306738.patch.37af7a64800e@nixpkgs.nixlore.dev>
References: <306738@nixpkgs.nixlore.dev> <306738.patch.37af7a64800e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306738#discussion_r1579262500
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -205,10 +211,13 @@ self = stdenv.mkDerivation {
> [...]
>      "-Dandroid-libbacktrace=disabled"
>  
> +    # from meson.build: Intel Ray Tracing is only supported on x86_64
> +    (lib.mesonEnable "intel-rt" (stdenv.hostPlatform == "x86_64-linux"))
> +
>    ] ++ lib.optionals stdenv.isLinux [
> -    "-Dglvnd=true"
> +    "-Dglvnd=enabled"

This will probably cause a merge conflict, since the code in Staging uses `lib.mesonBool`:

https://github.com/NixOS/nixpkgs/blob/1c4c369b07d2eaa9db33591d7916858a7dc95402/pkgs/development/libraries/mesa/default.nix#L244
