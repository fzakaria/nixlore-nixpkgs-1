From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings: format via nixfmt; bump to 2.3
Date: Sat, 09 Nov 2024 14:37:15 +0000
Message-ID: <354534.rc1835414570@nixpkgs.nixlore.dev>
In-Reply-To: <354534.rc1834758342@nixpkgs.nixlore.dev>
References: <354534@nixpkgs.nixlore.dev> <354534.rc1834758342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354534#discussion_r1835414570
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/wings/default.nix b/pkgs/applications/graphics/wings/default.nix
> @@ -25,14 +28,35 @@ stdenv.mkDerivation rec {
> [...]
> +    # Remove external dependency rules (such as libigl, eigen, cl)
> +    find . -type f -name "Makefile" -exec sed -i 's,libigl: _deps/libigl,,g' {} \;
> +    find . -type f -name "Makefile" -exec sed -i 's,eigen: _deps/eigen,,g' {} \;
> +    find . -type f -name "Makefile" -exec sed -i 's,cl: _deps/cl,,g' {} \;
> +    # The following lines were added during an update to 2.3 due to changes to the Makefile. Chances are
> +    # there are better ways to do this, but I'm not aware if there are. PRs welcome.
> +    # Remove any targets that depend on these dependencies (e.g., c_src)
> +    find . -type f -name "Makefile" -exec sed -i 's,c_src: $(DEPS),c_src:,g' {} \;

I completely forgot about this, good catch. I'll see what I can do.
