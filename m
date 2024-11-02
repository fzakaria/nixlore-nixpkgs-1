From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Sat, 02 Nov 2024 11:28:56 +0000
Message-ID: <351468.rc1826551547@nixpkgs.nixlore.dev>
In-Reply-To: <351468.rc1821804642@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.rc1821804642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1826551547
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btrfs-list/package.nix b/pkgs/by-name/bt/btrfs-list/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    install -D -t $out/bin btrfs-list
> +
> +    wrapProgram $out/bin/btrfs-list --prefix PATH : ${lib.makeBinPath [ btrfs-progs ]}
> +  '';

> What's this `runtimeDeps` attribute? Does it have any special behaviour in the context of `stdenv.mkDerivation`? If not, we should move it to a `let` binding IMO.

No, because we are making use of `finalAttrs` attribute, so it is overridable.

> What's `coreutils` useful for? I can run the command without that.

To prevent behavioral differences caused by impurity to the greater extent, such as on other distributions.
