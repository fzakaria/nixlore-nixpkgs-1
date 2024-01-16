From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-protocols: init at 0-unstable-2024-01-11
Date: Tue, 16 Jan 2024 18:41:08 +0000
Message-ID: <281025.rc1453849101@nixpkgs.nixlore.dev>
In-Reply-To: <281025.patch.a42d93aa85eb@nixpkgs.nixlore.dev>
References: <281025@nixpkgs.nixlore.dev> <281025.patch.a42d93aa85eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281025#discussion_r1453849101
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ wayland ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pop-os/cosmic-protocols";
> +    description = "Addtional wayland-protocols used by the COSMIC desktop environment";
> +    license = licenses.gpl3Only;

```suggestion
    license = [ licenses.mit licenses.gpl3Only ];
```

The protocol files are MIT licensed. There is GPL-3.0 code in the repository, even if it does not get installed, so we should probably include both
