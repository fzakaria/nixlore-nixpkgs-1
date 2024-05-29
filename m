From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Wed, 29 May 2024 08:08:56 +0000
Message-ID: <310073.rc1618413382@nixpkgs.nixlore.dev>
In-Reply-To: <310073.patch.8dce7dafcf03@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.patch.8dce7dafcf03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1618413382
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
> @@ -1,34 +1,39 @@
> [...]
> -  pname = "glfw";
> +  pname = "glfw${lib.optionalString withMinecraftPatch "-minecraft"}";
>  
>    src = fetchFromGitHub {
>      owner = "glfw";
>      repo = "GLFW";
> -    rev = version;
> +    rev = finalAttrs.version;

This is incorrect and worse than `rec`. See https://github.com/NixOS/nixpkgs/issues/310373
