From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ngrok: 3.10.1 -> 3.13.0
Date: Mon, 22 Jul 2024 07:22:32 +0000
Message-ID: <328897.rc1686083999@nixpkgs.nixlore.dev>
In-Reply-To: <328897.rc1685794601@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev> <328897.rc1685794601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897#discussion_r1686083999
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    install -D ngrok $out/bin/ngrok
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  # Stripping causes SEGFAULT on x86_64-darwin
> +  dontStrip = true;

I cannot test aarch64-darwin, so not 100% sure, but I've indeed now opted for stdenv.isDarwin :+1:
