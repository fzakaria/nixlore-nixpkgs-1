From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam: init at 0.10
Date: Sun, 18 May 2025 00:43:55 +0000
Message-ID: <408187.rc2094289968@nixpkgs.nixlore.dev>
In-Reply-To: <408187.rc2094265205@nixpkgs.nixlore.dev>
References: <408187@nixpkgs.nixlore.dev> <408187.rc2094265205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408187#discussion_r2094289968
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geteduroam/package.nix b/pkgs/by-name/ge/geteduroam/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  subPackages = [
> +    "cmd/geteduroam-gui"
> +    "cmd/geteduroam-notifcheck"
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/geteduroam-gui \
> +      --prefix PUREGOTK_LIB_FOLDER : ${finalAttrs.passthru.libraryPath}/lib

good catch, copy-pasted logic error from vinegar 
* https://github.com/NixOS/nixpkgs/pull/408210
