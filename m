From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 01 Aug 2024 16:20:05 +0000
Message-ID: <287852.rc1700469330@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1700469330
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,122 @@
> [...]
> +      extraLibs
> +      extraPaths
> +      binName
> +      factor-lang
> +      ;
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    buildInputs = [ finalAttrs.factor-lang ] ++ (lib.optional enableUI gdk-pixbuf);

```suggestion
    buildInputs = [ finalAttrs.factor-lang ] ++ (lib.optional enableUI gdk-pixbuf)
      ++ attrs.buildInputs or [ ];
```

(Don't ask me why the third term is not in the same line as the other two. It's `nixfmt`'s fault :stuck_out_tongue_winking_eye:.)
