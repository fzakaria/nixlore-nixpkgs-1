From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DocBook schemas: refactor to the unified `docbook` package, add 5.1 and 5.2
Date: Wed, 30 Oct 2024 00:19:17 +0000
Message-ID: <351706.rc1821686759@nixpkgs.nixlore.dev>
In-Reply-To: <351706.r2403307292@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev> <351706.r2403307292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706#discussion_r1821686759
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docbook/generic-sgml-dtd.nix b/pkgs/by-name/do/docbook/generic-sgml-dtd.nix
> @@ -0,0 +1,75 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    dst=$out/sgml/dtd/docbook-${finalAttrs.version}
> +    mkdir -p $dst
> +
> +    cp -prv dumpdir/* $dst/
> +    runHook postInstall
> +    sed -e "s/iso-/ISO/" -e "s/.gml//" -i $dst/docbook.cat

This line should be in postPatch.
