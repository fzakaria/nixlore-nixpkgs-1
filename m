From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Fri, 06 Dec 2024 20:10:29 +0000
Message-ID: <361450.rc1873923345@nixpkgs.nixlore.dev>
In-Reply-To: <361450.rc1873920032@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.rc1873920032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1873923345
X-GitHub-Login: corngood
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

What happens without the `||:`?  Maybe it's safe now that we have the interpreter check?

If we do need it, I think it would be good to have a comment explaining why.
