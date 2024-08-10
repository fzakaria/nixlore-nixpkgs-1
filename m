From: "ajgon" <ajgon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 17:00:28 +0000
Message-ID: <333700.rc1712674891@nixpkgs.nixlore.dev>
In-Reply-To: <333700.rc1712658720@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.rc1712658720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712674891
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsie/default.nix b/pkgs/applications/networking/instant-messengers/whatsie/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-fbbyh8Q1jbKY+4ZEexDvIrhdcP+uCYAnhtUQsSqS0jw=";
> +  };
> +
> +  buildInputs = [
> +    xorg.libX11
> +    xorg.libxcb
> +    full

It's a `libsForQt5.qt5.full` - but I noticed it's not actually necessary. `qtwebengine` will do the trick here, as this + qtbase satisfies the dependencies.
