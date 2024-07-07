From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Sun, 07 Jul 2024 21:29:26 +0000
Message-ID: <324637.rc1667768185@nixpkgs.nixlore.dev>
In-Reply-To: <324637.rc1667496082@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.rc1667496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1667768185
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    stdenv.cc.cc.libgcc
> +  ];
> +
> +  runtimeDependencies = [
> +    openssl
> +    wayland
> +    libxkbcommon
> +    libGL

> winit uses dlopen to open X and Wayland libraries and libGL, for better or for worse.

yeah, this is what i assumed when hakan reported the error. you can disregard this

though i do wonder if we need them in builldInputs as well if that's the case? maybe since they're just using dlopen, we don't need to resolve with the pkg-config
