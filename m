From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvsp: init at 3.41.0
Date: Wed, 06 Nov 2024 19:08:14 +0000
Message-ID: <353536.rc1831574341@nixpkgs.nixlore.dev>
In-Reply-To: <353536.rc1831448580@nixpkgs.nixlore.dev>
References: <353536@nixpkgs.nixlore.dev> <353536.rc1831448580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353536#discussion_r1831574341
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvsp/package.nix b/pkgs/by-name/op/openvsp/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    popd
> +  '';
> +
> +  installPhase = ''
> +    pushd build
> +    mkdir -p $out/bin
> +
> +    cp ./vsp/vsp $out/bin

There is not, the only thing that you can do with the Makefile is package a .deb and whatever an rpm based OS requires. You could then install the .deb file, but all it contains is a /opt containing the executable and supporting folders. This seemed more efficient.
