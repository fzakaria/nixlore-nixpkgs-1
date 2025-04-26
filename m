From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: 4.3.2 -> 4.3.5
Date: Sat, 26 Apr 2025 11:59:05 +0000
Message-ID: <401904.rc2061270000@nixpkgs.nixlore.dev>
In-Reply-To: <401904.patch.254d4b55914c@nixpkgs.nixlore.dev>
References: <401904@nixpkgs.nixlore.dev> <401904.patch.254d4b55914c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401904#discussion_r2061270000
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
> @@ -51,8 +52,13 @@ flutter324.buildFlutterApplication rec {
> [...]
>      sqlite
>      libayatana-appindicator
> +    jdk17_headless # JDK version used by upstream CI
>    ];
>  
> +  preFixup = ''
> +    rm $out/app/ente-auth/lib/libdartjni.so
> +  '';

Maybe add a comment explaining how this file got there and not needed?

Nit: this should be after `postInstall`
