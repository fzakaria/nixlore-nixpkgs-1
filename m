From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Wed, 17 Jul 2024 02:39:14 +0000
Message-ID: <326430.rc1680328840@nixpkgs.nixlore.dev>
In-Reply-To: <326430.rc1679886928@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev> <326430.rc1679886928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#discussion_r1680328840
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/get-plugins.nix b/pkgs/applications/editors/vim/plugins/get-plugins.nix
> @@ -1,19 +1,28 @@
> [...]
> +  } { } { };
> +  hasChecksum =
> +    value:
> +    lib.isAttrs value
> +    && lib.hasAttrByPath [
> +      "src"
> +      "outputHash"
> +    ] value;

Indeed this can be simplified and reformatted to just
```
  hasChecksum = value: value ? src.outputHash;
```

[Relevant motto](https://github.com/NixOS/rfcs/blob/62d1245ec1eae275edb996229585637035c02538/rfcs/0166-nix-formatting.md?plain=1#L78) from the RFC:

> *Bad code does not deserve good formatting.*

:laughing:
