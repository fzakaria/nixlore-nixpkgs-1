From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: init at 0.4.0
Date: Fri, 05 Jul 2024 03:43:58 +0000
Message-ID: <324393.rc1666212152@nixpkgs.nixlore.dev>
In-Reply-To: <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
References: <324393@nixpkgs.nixlore.dev> <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324393#discussion_r1666212152
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "chmouel";
> +    repo = "raffi";
> +    rev = "v${version}";
> +    hash = "sha256-i4PM82vGb9Z2pwW006114/h9crokVLUpLxNjr7tgAU8=";
> +  };
> +
> +  cargoHash = "sha256-DS56H2XjEgdXC9TKLjwyfLpFHB9dUThhr8pNFEJuAZE=";
> +

```suggestion

  nativeBuildInputs = [ makeBinaryWrapper ];

  postFixup = ''
    wrapProgram $out/bin/raffi \
      --prefix PATH : ${lib.makeBinPath ([ fuzzel ] ++ additionalPrograms)}
  '';

```
as this directly calls fuzzel [here](https://github.com/chmouel/raffi/blob/daa50934cfb5da22dc249fe7e0d4034f4e4b8611/src/main.rs#L150) and seems to regularly call other external executables, this should be wrapped with them accordingly
