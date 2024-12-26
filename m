From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Thu, 26 Dec 2024 20:53:45 +0000
Message-ID: <368404.rc1898104627@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898103055@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898103055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898104627
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      fast, feature-rich, and native. While there are many excellent terminal
> +      emulators available, they all force you to choose between speed,
> +      features, or native UIs. Ghostty provides all three.
> +    '';
> +    downloadPage = "https://ghostty.org/download";
> +
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

It's less that it doesn't build on Darwin and more it *can't* build on Darwin since xcodebuild has to be invoked outside of the Nix build environment. I think we should just repackage the .dmg for now until we somehow figure out a way to compile it with Nix
