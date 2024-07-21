From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] glew: default enableEGL to true
Date: Sun, 21 Jul 2024 13:10:42 +0000
Message-ID: <328805.rc1685736461@nixpkgs.nixlore.dev>
In-Reply-To: <328805.rc1685616899@nixpkgs.nixlore.dev>
References: <328805@nixpkgs.nixlore.dev> <328805.rc1685616899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328805#discussion_r1685736461
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
> @@ -1,6 +1,14 @@
> [...]
> +, cmake
> +, libGLU
> +, libXmu
> +, libXi
> +, libXext
>  , OpenGL
> -, enableEGL ? false
> +, enableEGL ? true

Made it `stdenv.isDarwin`, to be consistent with the other conditionals in that file
