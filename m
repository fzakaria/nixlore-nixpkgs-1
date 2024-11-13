From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gtklock: 3.0.0 -> 4.0.0 and plugins
Date: Wed, 13 Nov 2024 15:43:57 +0000
Message-ID: <350671.rc1840641867@nixpkgs.nixlore.dev>
In-Reply-To: <350671.rc1840525189@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev> <350671.rc1840525189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671#discussion_r1840641867
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    gtk3

I don't like this approach very much, but of course there are different opinions.

For example, `kdePackages` adopted your idea, as they omit a lot of dependencies that are common to other packages of the same type (and from the same source), but we did not create a `buildGnomeApplication` for the Gnome package (although this may omit a lot of lines, sometimes it may also complicate things)

To be honest, I don’t think one is better than the other. Propagation has its own problems, which is why sometimes we want to get rid of it. This depends more on the maintainer's preference and the specific situation of the problem being solved, while this doesn't seem like a place where this solution is needed.
