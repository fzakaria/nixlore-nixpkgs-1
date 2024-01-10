From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadershark: init at 0.1
Date: Wed, 10 Jan 2024 16:30:59 +0000
Message-ID: <278171.rc1447630791@nixpkgs.nixlore.dev>
In-Reply-To: <278171.patch.c1afdf8afcb2@nixpkgs.nixlore.dev>
References: <278171@nixpkgs.nixlore.dev> <278171.patch.c1afdf8afcb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278171#discussion_r1447630791
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadershark/package.nix b/pkgs/by-name/sh/shadershark/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  passthru.updateScript = [ ./update.sh finalAttrs.src.url ];
> +
> +  meta = with lib; {
> +    mainProgram = "shader-shark";
> +    description = "OpenGL/X11 application for GNU/Linux consisting of a single window that shows simple 3D scene of a textured rectangle with applied vertex and fragment shaders (GLSL)";
> +    homepage = "https://graphics.globalcode.info/v_0/shader-shark.xhtml";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.lucasew ];

Since this uses `libGLU` I am assuming this is not supposed to be used anywhere else expect Linux.

Can you set `meta.platforms`?
