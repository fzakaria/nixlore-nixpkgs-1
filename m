From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Wed, 29 May 2024 15:07:37 +0000
Message-ID: <310073.rc1619060600@nixpkgs.nixlore.dev>
In-Reply-To: <310073.rc1618413382@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.rc1618413382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1619060600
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

> While I do agree that it's incorrect, I don't think this is worse than `rec`, especially, as `version` is the only reason `rec` was used before.

No, it is worse. Before the change, note that `rec` is a akin to copy the string textually, overriding `version` will only change the `version` attribute but not `src`, it will work for people using `3+myownpatch` (I don't think everyone like adding suffix to `pname`). With your change, overriding `version` but not `src` will immediately result in a silent unreliable behavior.

> I don't think it's in the scope of this PR to fix this inherent issue with `finalAttrs`.

If you agree this is off-topic, then do not "conveniently" change it in this PR (or "accidentally" for users who don't like it).
