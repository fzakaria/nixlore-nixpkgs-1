From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Tue, 31 Dec 2024 18:41:53 +0000
Message-ID: <369574.rc1900231163@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1900231163
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-ui.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-ui.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  postPatch = ''
> +    substituteInPlace depends/mglpp/depends/mgl/src/gl.c \
> +      --replace-fail "libGL.so.1" "${lib.getLib libglvnd}/lib/libGL.so.1" \
> +      --replace-fail "libGLX.so.0" "${lib.getLib libglvnd}/lib/libGLX.so.0" \
> +      --replace-fail "libEGL.so.1" "${lib.getLib libglvnd}/lib/libEGL.so.1"

same thing as i mentioned above
