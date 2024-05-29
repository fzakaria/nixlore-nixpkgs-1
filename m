From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Wed, 29 May 2024 08:44:55 +0000
Message-ID: <310073.rc1618476117@nixpkgs.nixlore.dev>
In-Reply-To: <310073.rc1618413382@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.rc1618413382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1618476117
X-GitHub-Login: Scrumplex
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

While I do agree that it's incorrect, I don't think this is worse than `rec`, especially, as `version` is the only reason `rec` was used before.

I don't think it's in the scope of this PR to fix this inherent issue with `finalAttrs` as long as an alternative convention isn't widely established in Nixpkgs.
