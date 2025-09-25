From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wasabibackend: 2.0.2.1 -> 2.3.1
Date: Thu, 25 Sep 2025 18:51:43 +0000
Message-ID: <361232.rc2380044847@nixpkgs.nixlore.dev>
In-Reply-To: <361232.patch.ea36b4725afb@nixpkgs.nixlore.dev>
References: <361232@nixpkgs.nixlore.dev> <361232.patch.ea36b4725afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361232#discussion_r2380044847
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasabibackend/package.nix b/pkgs/by-name/wa/wasabibackend/package.nix
> @@ -35,26 +36,29 @@ buildDotnetModule rec {
> [...]
> -    maintainers = with maintainers; [ mmahut ];
> +    license = lib.licenses.mit;
> +    mainProgram = "WasabiBackend";
> +    maintainers = with lib.maintainers; [
> +      mmahut
> +    ];
>      platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

The dependencies are binary code but the package itself is compiled from source, no?
