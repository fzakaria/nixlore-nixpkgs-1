From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binary-ninja: init at 4.2.6455
Date: Mon, 09 Dec 2024 12:26:21 +0000
Message-ID: <360314.rc1875896703@nixpkgs.nixlore.dev>
In-Reply-To: <360314@nixpkgs.nixlore.dev>
References: <360314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360314#discussion_r1875896703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binary-ninja/package.nix b/pkgs/by-name/bi/binary-ninja/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp ./binaryninja $out/bin
> +    wrapProgram $out/bin/binaryninja --prefix LD_LIBRARY_PATH ":" ${libs}

Why are we not using autopatchelfhook?
