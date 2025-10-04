From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 10:05:00 +0000
Message-ID: <369574.rc2403888926@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2403888926
X-GitHub-Login: timschumi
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

This lost the suggestion about doing this via a wrapper instead, probably during the by-name move.
