From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrord: init at 3.125.0
Date: Fri, 22 Nov 2024 09:40:16 +0000
Message-ID: <349722.rc1853628971@nixpkgs.nixlore.dev>
In-Reply-To: <349722.patch.f9b403d5d350@nixpkgs.nixlore.dev>
References: <349722@nixpkgs.nixlore.dev> <349722.patch.f9b403d5d350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349722#discussion_r1853628971
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirrord/package.nix b/pkgs/by-name/mi/mirrord/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "mirrord";
> +  version = manifest.version;
> +
> +  src =
> +    let
> +      system = stdenv.hostPlatform.system;
> +    in
> +    fetchurl (manifest.assets.${system} or (throw "Unsupported system: ${system}"));

It won't evaluate for platforms that are not listed in `meta.platforms` anyway.
```suggestion
    fetchurl (manifest.assets.${system});
```
