From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomboy-ng: init at 0.40
Date: Sat, 08 Jun 2024 22:15:37 +0000
Message-ID: <318263.rc1632120533@nixpkgs.nixlore.dev>
In-Reply-To: <318263.patch.187dff008976@nixpkgs.nixlore.dev>
References: <318263@nixpkgs.nixlore.dev> <318263.patch.187dff008976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318263#discussion_r1632120533
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      at-spi2-atk
> +      xorg.libX11
> +      libnotify
> +    ];
> +
> +    patches = [ ./simplify-build-script.patch ];
> +
> +    preBuild = "ln -s ../kcontrols kcontrols";

```suggestion
    preBuild = "ln -s ${finalAttrs.passthru.kcontrols} kcontrols";
```
