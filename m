From: "Panky-codes" <Panky-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 08:09:39 +0000
Message-ID: <321521.rc1650541386@nixpkgs.nixlore.dev>
In-Reply-To: <321521.rc1650488073@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.rc1650488073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650541386
X-GitHub-Login: Panky-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp vmctl $out/bin
> +    cp -r cmd $out/bin
> +    cp -r common $out/bin
> +    cp -r contrib $out/bin
> +    cp -r lib $out/bin

Hmm, at the moment everything id done relative to `BASEDIR`, and that is why I put it all in the bin folder. So you think we can patch "${BASEDIR}" with something like `${nixpath-vmctl}/lib` in the scripts?
