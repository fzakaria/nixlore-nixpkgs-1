From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Fri, 06 Dec 2024 20:08:00 +0000
Message-ID: <361450.rc1873920032@nixpkgs.nixlore.dev>
In-Reply-To: <361450.patch.a00e463c988f@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.patch.a00e463c988f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1873920032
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

This error handling is going to change the behaviour a bit.  I'm not sure if it's a problem, but previously, if `--set-interpreter` failed, `--add-needed` would still happen.

Unfortunately it's not clear why errors were being ignored in the first place.
