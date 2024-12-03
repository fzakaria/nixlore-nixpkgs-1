From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 20:21:35 +0000
Message-ID: <361450.rc1868317388@nixpkgs.nixlore.dev>
In-Reply-To: <361450.rc1868311494@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.rc1868311494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1868317388
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -31,34 +31,42 @@ writeShellScriptBin "patch-nupkgs" (
> [...]
> -            "$tmp" ||:
> +
> +          # Only patch the interpreter if it had one to begin with.
> +          if interpreter=$(${patchelf}/bin/patchelf --print-interpreter "$p") \
> +            && [ -n "$interpreter" ]; then
> +            ${patchelf}/bin/patchelf \
> +              --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
> +              "$tmp" ||:

It's not a big deal.  I only mentioned it because of the new `if`, but now I see that it was already checking for an interpreter before getting here.
