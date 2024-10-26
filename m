From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce: fix native-image standalone usage by wrapping Nix env variables
Date: Sat, 26 Oct 2024 18:00:58 +0000
Message-ID: <351494.rc1817898712@nixpkgs.nixlore.dev>
In-Reply-To: <351494.patch.bc1bc1aa3396@nixpkgs.nixlore.dev>
References: <351494@nixpkgs.nixlore.dev> <351494.patch.bc1bc1aa3396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351494#discussion_r1817898712
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -120,27 +120,39 @@ let
> [...]
> -
> -      wrapProgram $out/bin/native-image \
> -        --prefix PATH : ${binPath} \
> -        ${toString (map (l: "--add-flags '-H:CLibraryPath=${l}/lib'") cLibs)}
> -    '';
> +    postInstall =
> +      let
> +        darwinArgs = lib.optionals stdenv.hostPlatform.isDarwin [

Almost sure that we also want to apply those to non-Darwin systems.
