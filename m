From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] deepin desktop environment: update
Date: Sat, 15 Jun 2024 22:00:28 +0000
Message-ID: <310778.rc1641568295@nixpkgs.nixlore.dev>
In-Reply-To: <310778.patch.2550a7438509@nixpkgs.nixlore.dev>
References: <310778@nixpkgs.nixlore.dev> <310778.patch.2550a7438509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310778#discussion_r1641568295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/tools/deepin-anything/default.nix b/pkgs/desktops/deepin/tools/deepin-anything/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/CMakeLists.txt \
> +      --replace-fail 'add_subdirectory("kernelmod")' " "
> +    substituteInPlace src/server/backend/CMakeLists.txt \
> +      --replace-warn "/usr" "$out" \
> +      --replace-warn "/etc" "$out/etc"

Shouldn't this also be --replace-fail?
