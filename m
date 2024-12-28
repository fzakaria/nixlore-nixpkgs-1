From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Sat, 28 Dec 2024 02:37:43 +0000
Message-ID: <368404.rc1898778664@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898778398@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898778398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898778664
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +      features, or native UIs. Ghostty provides all three.
> +    '';
> +    downloadPage = "https://ghostty.org/download";
> +
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "ghostty";
> +    outputsToInstall = finalAttrs.outputs;

Because the base Ghostty package requires that all of the other outputs are installed. They are split out so that `ghostty.terminfo`, `ghostty.shell_integration`, and `ghostty.vim` can be installed on a headless system without pulling in the main Ghostty binary and all of it's dependencies.
