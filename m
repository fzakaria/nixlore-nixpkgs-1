From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycastr: init at 0.9.18
Date: Thu, 04 Jul 2024 20:25:03 +0000
Message-ID: <323232.rc1666045925@nixpkgs.nixlore.dev>
In-Reply-To: <323232.rc1665098469@nixpkgs.nixlore.dev>
References: <323232@nixpkgs.nixlore.dev> <323232.rc1665098469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323232#discussion_r1666045925
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycastr/package.nix b/pkgs/by-name/ke/keycastr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  sourceRoot = ".";
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,Applications}
> +    cp -r KeyCastr.app $out/Applications/

Darwin apps are just folders, and `install` - as far as I'm aware - does not not perform recursive copy of folders
