From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Fri, 06 Dec 2024 20:23:33 +0000
Message-ID: <361450.rc1873936002@nixpkgs.nixlore.dev>
In-Reply-To: <361450.rc1873920032@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.rc1873920032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1873936002
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -31,45 +31,54 @@ writeShellScriptBin "patch-nupkgs" (
> [...]
> +              --add-needed libicuuc.so \
> +              --add-needed libz.so \
> +              --add-needed libssl.so \
> +              "$tmp"
> +            ${patchelf}/bin/patchelf \
> +              --add-rpath "${binaryRPath}" \
> +              "$tmp"
> +          ) ||:

I'm not sure what happens without it. I think it should be nothing, however I'm not sure.

I'll test by removing it and running `nixpkgs-review`.
