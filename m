From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions.systemd-manager: package manually
Date: Fri, 21 Jun 2024 09:24:22 +0000
Message-ID: <321469.rc1648678652@nixpkgs.nixlore.dev>
In-Reply-To: <321469.patch.679224d7c76a@nixpkgs.nixlore.dev>
References: <321469@nixpkgs.nixlore.dev> <321469.patch.679224d7c76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321469#discussion_r1648678652
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/systemd-manager/default.nix b/pkgs/desktops/gnome/extensions/systemd-manager/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "systemd-manager";
> +    rev = "v${version}";
> +    hash = "sha256-JecSIRj582jJWdrCQYBWFRkIhosxRhD3BxSAy8/0nVw=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/gnome-shell/extensions/
> +    mv systemd-manager@hardpixel.eu $out/share/gnome-shell/extensions/

Maybe use `install`? Never fully understood why that is considered better, but I often see people preferring it. Also it makes the expression more concise.
