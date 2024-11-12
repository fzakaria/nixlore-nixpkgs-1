From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Tue, 12 Nov 2024 19:57:37 +0000
Message-ID: <351468.rc1838694666@nixpkgs.nixlore.dev>
In-Reply-To: <351468.rc1821804642@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.rc1821804642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1838694666
X-GitHub-Login: asymmetric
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

I chose to inline the runtime deps, instead of defining an attribute for them, because IIUC that attribute would end up in the derivation, which seems unclean to me. The other reason is that I don't see a need for allowing overriding the set of runtime dependencies for this package specifically -- if it's something we want to do for all (or a subset) of packages, we should do it more formally, and document it, IMO.
