From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse_m908: init at 3.4
Date: Wed, 10 Jul 2024 13:57:34 +0000
Message-ID: <326060.rc1672323165@nixpkgs.nixlore.dev>
In-Reply-To: <326060@nixpkgs.nixlore.dev>
References: <326060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326060#discussion_r1672323165
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mouse_m908/default.nix b/pkgs/os-specific/linux/mouse_m908/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cp keymap.md $out/share/doc/mouse_m908 && \
> +    cp mouse_m908.1 $out/share/man/man1
> +  '';
> +
> +  src = fetchFromGitHub {
> +    owner = "dokutan";
> +    repo = "mouse_m908";
> +    rev = "6e48ff76cfe2e199215e4c9a916fbc34619ab227";

Please reference version (`stdenv.mkDerivation (finalAttrs: {...})`) and `rev = "v${finalAttrs.version}";`
