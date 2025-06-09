From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: init at 0.25.1
Date: Mon, 09 Jun 2025 10:57:24 +0000
Message-ID: <414584.rc2135513582@nixpkgs.nixlore.dev>
In-Reply-To: <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
References: <414584@nixpkgs.nixlore.dev> <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584#discussion_r2135513582
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      --set QUINT_HOME "$out/.quint" \
> +      --prefix PATH : ${lib.makeBinPath [ jre ]}
> +
> +    install -Dm755 ${quint-evaluator}/bin/quint_evaluator -t $out/.quint/rust-evaluator-v${evaluatorVersion}/
> +
> +    mkdir -p $out/.quint/apalache-dist-${apalacheVersion}
> +    cp -r ${apalacheDist} $out/.quint/apalache-dist-${apalacheVersion}/apalache
> +    chmod +x $out/.quint/apalache-dist-${apalacheVersion}/apalache/bin/apalache-mc

I can't because I need to `chmod +x` the bin files, so I need a copy of the ones from nix store (instead of a link)
