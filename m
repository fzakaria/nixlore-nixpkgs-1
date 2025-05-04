From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-relay-typefaces: init at 2025-03-20, subsumes kreative-square-fonts
Date: Sun, 04 May 2025 09:10:36 +0000
Message-ID: <399148.rc2072563539@nixpkgs.nixlore.dev>
In-Reply-To: <399148.patch.91f06db7c872@nixpkgs.nixlore.dev>
References: <399148@nixpkgs.nixlore.dev> <399148.patch.91f06db7c872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399148#discussion_r2072563539
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15645,6 +15645,13 @@ with pkgs;
>      vm = callPackage ../applications/audio/open-music-kontrollers/vm.nix { };
>    };
>  
> +  inherit (callPackages ../data/fonts/open-relay { })
> +    constructium
> +    fairfax
> +    fairfax-hd
> +    kreative-square

Nit: Would it make more sense to use something like `open-relay-fonts.kreative-square` for the name? My Nix is rusty and to me this just looks like we're expecting users to install the fonts only by their name. But these fonts all come from `open-relay` so maybe it makes sense to group them together somehow?
