From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 07:01:16 +0000
Message-ID: <307833.rc1585952457@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585952457
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialx/package.nix b/pkgs/by-name/ma/materialx/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin (
> +      with darwin.apple_sdk.frameworks;
> +      [
> +        OpenGL
> +        Cocoa
> +      ]
> +    )
> +    ++ lib.optionals (!stdenv.isDarwin) [

❓ Is this equivalent, yet more explicit?
```suggestion
    ++ lib.optionals (stdenv.isLinux) [
```
