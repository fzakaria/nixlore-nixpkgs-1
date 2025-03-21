From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Fri, 21 Mar 2025 10:16:47 +0000
Message-ID: <389873.rc2007272192@nixpkgs.nixlore.dev>
In-Reply-To: <389873.patch.8b2100478002@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.patch.8b2100478002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2007272192
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -69,34 +85,15 @@ let
> [...]
> -    '' + ''
> -      cp -r ${monorepoSrc}/${pname} "$out"
> -    '' + lib.optionalString (lib.versionAtLeast release_version "14") ''
> -      cp -r ${monorepoSrc}/third-party "$out"
> -    '' + lib.optionalString enablePolly ''
> -      chmod u+w "$out/${pname}/tools"
> -      cp -r ${monorepoSrc}/polly "$out/${pname}/tools"
> -    '') else src;

Might make sense to just leave this where it was in the "move doCheck" commit? Otherwise its diff is confusingly big.
