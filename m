From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Fri, 09 Aug 2024 03:02:18 +0000
Message-ID: <300764.rc1710618956@nixpkgs.nixlore.dev>
In-Reply-To: <300764.patch.999df5035f41@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev> <300764.patch.999df5035f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#discussion_r1710618956
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amf/package.nix b/pkgs/by-name/am/amf/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 opt/amdgpu-pro/lib/x86_64-linux-gnu/* -t $out/lib
> +
> +    runHook postInstall
> +  '';

Nit: It's a bit weird to declare preFixup above installPhase because they happen in reverse order.
