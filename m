From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby: 0.11.1 -> 0.18.0
Date: Tue, 22 Oct 2024 10:23:52 +0000
Message-ID: <350323.rc1810452139@nixpkgs.nixlore.dev>
In-Reply-To: <350323.rc1810007239@nixpkgs.nixlore.dev>
References: <350323@nixpkgs.nixlore.dev> <350323.rc1810007239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350323#discussion_r1810452139
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -107,55 +131,85 @@ rustPlatform.buildRustPackage {
> [...]
> +    ++ optionals enableCuda cudaBuildInputs
> +    ++ optionals enableRocm rocmBuildInputs;
> +
> +  postInstall = ''
> +      # NOTE: Project contains a subproject for building llama-server
> +      # But, we already have a derivation for this
> +    ln -s ${lib.getExe' llama-cpp "llama-server"} $out/bin/llama-server
> +  '';

I can try seeing if just wrapping it works. I went straight to this because the project builds the exe and places it next to it and when it can't find the binary it specifically said to be in the same directory with it. I wasn't sure if it was coded to check a relative file path.
