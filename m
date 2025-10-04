From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 13:23:18 +0000
Message-ID: <369574.rc2403972980@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc2403888926@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc2403888926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2403972980
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace depends/mglpp/depends/mgl/src/gl.c \
> +      --replace-fail "libGL.so.1" "${lib.getLib libglvnd}/lib/libGL.so.1" \
> +      --replace-fail "libGLX.so.0" "${lib.getLib libglvnd}/lib/libGLX.so.0" \
> +      --replace-fail "libEGL.so.1" "${lib.getLib libglvnd}/lib/libEGL.so.1"
> +  '';

See this thread https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1900230614. In my opinion using full store paths is more in line with the spirit of nix, this patch is effectively the same thing patchelf would do, just for a dynamically loaded library.
