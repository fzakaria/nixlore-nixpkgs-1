From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw-minecraft: merge glfw-wayland-minecraft into glfw
Date: Wed, 29 May 2024 15:41:00 +0000
Message-ID: <310073.rc1619110445@nixpkgs.nixlore.dev>
In-Reply-To: <310073.rc1618413382@nixpkgs.nixlore.dev>
References: <310073@nixpkgs.nixlore.dev> <310073.rc1618413382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310073#discussion_r1619110445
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

I am pretty sure we have different priorities here. From the package maintainer's view, the use of rec makes the derivation source harder to comprehend, as it can be unclear where some variables might be coming from. As a compromise, I could do something like the following instead:

```nix
let
  version = "x.y.z";
in
stdenv.mkDerivation {
  ...
  inherit version;

  src = fetchFromGitHub {
    ...
    inherit version;
  };
  ...
}
```
