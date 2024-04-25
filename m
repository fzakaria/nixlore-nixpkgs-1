From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DRAFT: mesa: 24.0.5 -> 24.1.0-rc1
Date: Thu, 25 Apr 2024 10:58:23 +0000
Message-ID: <306738.rc1579280444@nixpkgs.nixlore.dev>
In-Reply-To: <306738.rc1579262500@nixpkgs.nixlore.dev>
References: <306738@nixpkgs.nixlore.dev> <306738.rc1579262500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306738#discussion_r1579280444
X-GitHub-Login: matdibu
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

I changed it because of a build warning, I'll keep that in mind 👍🏻
