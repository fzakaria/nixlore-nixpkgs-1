From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Sat, 09 Nov 2024 18:21:22 +0000
Message-ID: <331580.rc1835483189@nixpkgs.nixlore.dev>
In-Reply-To: <331580.patch.b22d47a1b878@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.patch.b22d47a1b878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1835483189
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -22,25 +24,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    install -D earlyoom $out/bin/earlyoom
> -  '' + lib.optionalString withManpage ''
> -    installManPage earlyoom.1
> -  '' + ''
> -    runHook postInstall
> -  '';
> +    "PREFIX=${placeholder "out"}"
> +  ] ++ lib.optional withManpage "MANDIR=${placeholder "man"}/share/man";

Does this placeholder work? Usually I bumped into some issues.
