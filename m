From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-cjk-serif-static: init at Serif2.003
Date: Sat, 26 Oct 2024 16:48:34 +0000
Message-ID: <351316.rc1817889124@nixpkgs.nixlore.dev>
In-Reply-To: <351316.patch.c9eddce63eab@nixpkgs.nixlore.dev>
References: <351316@nixpkgs.nixlore.dev> <351316.patch.c9eddce63eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351316#discussion_r1817889124
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
> @@ -3,23 +3,44 @@
> [...]
> +    if static then
> +      ''
> +        install -m444 -Dt $out/share/fonts/opentype/noto-cjk Serif/OTC/*.ttc
> +      ''
> +    else
> +      ''
> +        install -m444 -Dt $out/share/fonts/opentype/noto-cjk Serif/Variable/OTC/*.otf.ttc
> +      '';

Since a good part of the command is shared, you may also prefer to inline the expression:

```nix
install -m444 -Dt $out/share/fonts/opentype/noto-cjk ${if static then "Serif/OTC/*.ttc" else "Serif/Variable/OTC/*.otf.ttc"}
```

(or use a `let` for the files to copy to make it clearer)
