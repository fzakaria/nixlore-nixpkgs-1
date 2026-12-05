From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Sat, 05 Dec 2026 08:42:12 +0000
Message-ID: <596440.rc4810083576@nixpkgs.nixlore.dev>
In-Reply-To: <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.patch.d2554b8b03e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4810083576
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205084212.i3Xmyg0v_t2aYe1oPuHgTiLJEnzBxqcmeO2FgJ9pKuI@z>

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    NIX_CFLAGS_COMPILE = "-Wno-error=shadow -Wno-error=maybe-uninitialized";
> +  };
> +
> +  runtimeDependencies = [ (lib.getLib gamemode) ];
> +
> +  postInstall = ''
> +    install -Dm644 $src/dist/io.github.zortos293.lichii.desktop \
> +    -t $out/share/applications

Ideally, this should be done by the upstream install scripts. Consider sending them a patch but it's not a blocker.
