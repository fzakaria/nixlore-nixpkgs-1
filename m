From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 20:42:43 +0000
Message-ID: <346463.rc1792483893@nixpkgs.nixlore.dev>
In-Reply-To: <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1792483893
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,opt}
> +    install -m555 -D syncscribble/Release/Write $out/opt/
> +    install -m444 -D scribbleres/Intro.svg $out/opt/
> +    ln -s ${roboto}/share/fonts/truetype/Roboto-Regular.ttf $out/opt/Roboto-Regular.ttf
> +
> +    ln -s ../opt/Write $out/bin/Write

This strikes me as a lot cleaner, thanks!
