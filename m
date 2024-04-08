From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app: init at 0.7.1
Date: Mon, 08 Apr 2024 12:46:40 +0000
Message-ID: <289149.rc1555781123@nixpkgs.nixlore.dev>
In-Reply-To: <289149.rc1536656950@nixpkgs.nixlore.dev>
References: <289149@nixpkgs.nixlore.dev> <289149.rc1536656950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289149#discussion_r1555781123
X-GitHub-Login: SuperSandro2000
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

I don't think wrapGAppsHook should cause any issues here. Maybe if you run it in postFixup, you need to target the none wrapped binary instead.
