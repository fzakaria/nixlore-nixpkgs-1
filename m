From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: init at 0.7.1
Date: Thu, 25 Apr 2024 00:00:20 +0000
Message-ID: <289149.rc1578650526@nixpkgs.nixlore.dev>
In-Reply-To: <289149.rc1536656950@nixpkgs.nixlore.dev>
References: <289149@nixpkgs.nixlore.dev> <289149.rc1536656950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289149#discussion_r1578650526
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      ];
> +
> +      binPath = lib.makeBinPath [ xorg.xrandr ];
> +
> +      args =
> +        [ "--prefix PATH : ${lib.makeSearchPath "bin/java" jdks}" ]
> +        ++ lib.optionals stdenv.isLinux [
> +          "--set LD_LIBRARY_PATH ${addOpenGLRunpath.driverLink}/lib:${libPath}"

i was able to get both to apply, but it seems patching the rpath of the app itself doesn't help minecraft in detecting the libraries. setting `LD_LIBRARY_PATH` here is the only way i could get this to work
