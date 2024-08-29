From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 2.0.6 -> 2.1.6
Date: Thu, 29 Aug 2024 13:29:22 +0000
Message-ID: <335619.rc1736214949@nixpkgs.nixlore.dev>
In-Reply-To: <335619.patch.40664f7655f8@nixpkgs.nixlore.dev>
References: <335619@nixpkgs.nixlore.dev> <335619.patch.40664f7655f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335619#discussion_r1736214949
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -18,12 +19,30 @@
> [...]
> +  in cargo-tauri.overrideAttrs (drv: {
> +    inherit src version;
> +    cargoDeps = drv.cargoDeps.overrideAttrs (lib.const {
> +      inherit src;
> +      name = "tauri-${version}-vendor.tar.gz";
> +      outputHash = "sha256-BrIH0JkGMp68O+4B+0g7X3lSdNSPXo+otlBgslCzPZE=";
> +    });
> +  });

Why isn't this a top level package? If this package needs it, others might too, right?
