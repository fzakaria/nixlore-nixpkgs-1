From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealist: 2.0.6 -> 2.1.6
Date: Fri, 30 Aug 2024 09:00:59 +0000
Message-ID: <335619.rc1738253766@nixpkgs.nixlore.dev>
In-Reply-To: <335619.rc1736214949@nixpkgs.nixlore.dev>
References: <335619@nixpkgs.nixlore.dev> <335619.rc1736214949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335619#discussion_r1738253766
X-GitHub-Login: MDM23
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

Definitely makes sense! :+1: But it might needs to be coordinated with https://github.com/NixOS/nixpkgs/pull/335751
