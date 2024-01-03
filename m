From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Wed, 03 Jan 2024 20:14:10 +0000
Message-ID: <278498.rc1440897915@nixpkgs.nixlore.dev>
In-Reply-To: <278498.rc1440865409@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.rc1440865409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1440897915
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    makeWrapper ${jdk8}/bin/java $out/bin/bytecode-viewer \

Yes. We can use the default one. Fixed on top of the file. Thanks
