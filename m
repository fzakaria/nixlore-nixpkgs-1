From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.8.5 -> 0.10.0
Date: Sun, 17 Dec 2023 18:46:47 +0000
Message-ID: <274806.rc1429240878@nixpkgs.nixlore.dev>
In-Reply-To: <274806.patch.b94c806d9380@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev> <274806.patch.b94c806d9380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806#discussion_r1429240878
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
> @@ -6,37 +6,42 @@
> [...]
> +  cargoHash = "sha256-0Vwx80XxrJX8C293+4qgRr0pTMV6Jy3IBNQISzFxyr0=";
>  
>    nativeBuildInputs = [ asciidoctor installShellFiles ];
>  
>    postInstall = ''
>      # Built by ./build.rs using `asciidoctor`
> -    installManPage ./target/*/release/build/qrtool*/out/*.?
> +    installManPage ./target/*/release/build/${name}*/out/*.?

using `pname` in here and other places is an anti pattern.

eg if repo gets renamed tomorrow ( eg fork ) unlikely that all other references will also be renamed
