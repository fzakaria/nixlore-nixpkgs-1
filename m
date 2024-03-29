From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grandperspective: set mainProgram, link $out/bin
Date: Fri, 29 Mar 2024 17:08:40 +0000
Message-ID: <300024.rc1544702517@nixpkgs.nixlore.dev>
In-Reply-To: <300024.rc1544633116@nixpkgs.nixlore.dev>
References: <300024@nixpkgs.nixlore.dev> <300024.rc1544633116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300024#discussion_r1544702517
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/grandperspective/default.nix b/pkgs/os-specific/darwin/grandperspective/default.nix
> @@ -12,9 +12,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cp -R . "$out/Applications/GrandPerspective.app"
> +    trampoline="$out/bin/grandperspective"
> +    >"$trampoline" cat <<EOF
> +#!${runtimeShell}
> +
> +exec '$out/Applications/GrandPerspective.app/Contents/MacOS/GrandPerspective' "\$@"
> +EOF
> +    chmod 755 "$trampoline"

yeah good idea, didn't think about that 👍
