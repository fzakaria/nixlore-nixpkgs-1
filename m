From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Thu, 04 Apr 2024 06:18:34 +0000
Message-ID: <301204.rc1550990062@nixpkgs.nixlore.dev>
In-Reply-To: <301204.patch.c3be03ad44d9@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev> <301204.patch.c3be03ad44d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#discussion_r1550990062
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
> @@ -26,6 +34,16 @@ buildGoModule rec {
> [...]
> +    postBuild = ''
> +      wrapProgram "$out/bin/vale" \
> +        --set VALE_STYLES_PATH "$out/share/vale/styles/"
> +    '';
> +  };
> +
>    meta = with lib; {
>      description = "A syntax-aware linter for prose built with speed and extensibility in mind";

Maybe we could add a `longDescription` to vale hinting how to use vale with styles?
