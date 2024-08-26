From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: 7.3 -> 8.0
Date: Mon, 26 Aug 2024 14:52:43 +0000
Message-ID: <337100.rc1731371522@nixpkgs.nixlore.dev>
In-Reply-To: <337100.patch.06de6ba67f84@nixpkgs.nixlore.dev>
References: <337100@nixpkgs.nixlore.dev> <337100.patch.06de6ba67f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337100#discussion_r1731371522
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -48,11 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = lib.optionals docSupport [ "-DBUILD_DOC=ON" ]
>      ++ lib.optionals stdenv.hostPlatform.isLinux [ "-DHAVE_LINUXSPI=ON" "-DHAVE_PARPORT=ON" ];
>  
> -  # dvips output references texlive in comments, resulting in a huge closure
> -  postInstall = lib.optionalString docSupport ''
> -    rm $out/share/doc/avrdude/*.ps
> -  '';

Is this no longer the case?
