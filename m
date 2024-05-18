From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: fix build
Date: Sat, 18 May 2024 08:07:58 +0000
Message-ID: <312610.rc1605699087@nixpkgs.nixlore.dev>
In-Reply-To: <312610.patch.b0997943982a@nixpkgs.nixlore.dev>
References: <312610@nixpkgs.nixlore.dev> <312610.patch.b0997943982a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312610#discussion_r1605699087
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
> @@ -39,7 +42,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> -    install -Dm755 platformsh $out/bin/platformsh
> +    install -Dm755 platform $out/bin/platform
> +
> +    installShellCompletion completion/bash/platform.bash \

Wait, can it detect zsh in this case? See https://nixos.org/manual/nixpkgs/unstable/#installshellfiles
