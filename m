From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfs_undelete: new at 2023-04-12
Date: Fri, 19 Jan 2024 18:07:08 +0000
Message-ID: <281881.rc1459468676@nixpkgs.nixlore.dev>
In-Reply-To: <281881.rc1459440100@nixpkgs.nixlore.dev>
References: <281881@nixpkgs.nixlore.dev> <281881.rc1459440100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281881#discussion_r1459468676
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfs-undelete/package.nix b/pkgs/by-name/xf/xfs-undelete/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper tcl-8_6.tclPackageHook ];
> +
> +  tclWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath [ tcl-8_6 ]) ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 xfs_undelete -t $out/bin
> +    runHook postInstall

The manpage works.
