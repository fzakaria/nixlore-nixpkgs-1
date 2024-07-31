From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 31 Jul 2024 01:23:46 +0000
Message-ID: <287852.rc1697776544@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1697776544
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-factor-application.nix b/pkgs/development/compilers/factor-lang/mk-factor-application.nix
> @@ -0,0 +1,115 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ] ++ nativeBuildInputs;
> +
> +  buildInputs  = [
> +    factor-lang
> +  ] ++ (lib.optional enableUI gdk-pixbuf)
> +    ++ buildInputs;
> +
> +  buildPhase = ''

```suggestion
  buildPhase = attrs.buildPhase or ''
```
