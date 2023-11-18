From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Sat, 18 Nov 2023 13:54:57 +0000
Message-ID: <268055.rc1398213225@nixpkgs.nixlore.dev>
In-Reply-To: <268055.r1738407748@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev> <268055.r1738407748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1398213225
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/when/default.nix b/pkgs/applications/misc/when/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -m 755 when $out/bin/

I just put it together that this is a Perl script. You need to `patchShebangs` for it to work correctly.
