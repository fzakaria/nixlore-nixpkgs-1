From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: init at 18.2.0
Date: Tue, 22 Oct 2024 02:07:54 +0000
Message-ID: <350257.rc1809745427@nixpkgs.nixlore.dev>
In-Reply-To: <350257.rc1809332641@nixpkgs.nixlore.dev>
References: <350257@nixpkgs.nixlore.dev> <350257.rc1809332641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350257#discussion_r1809745427
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server-bin/package.nix b/pkgs/by-name/an/angular-language-server-bin/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  buildInputs = [ nodejs ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 server/bin/ngserver $out/bin/ngserver
> +    install -Dm755 server/index.js $out/index.js

@SuperSandro2000 No because the upstream unwrapped `ngserver.bin` calls the index.js file with the relative path `..`. What would be the advantage of having them both at $out?
