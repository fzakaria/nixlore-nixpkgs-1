From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Fri, 02 Aug 2024 00:50:03 +0000
Message-ID: <331580.rc1701052683@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1701019955@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1701019955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1701052683
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -24,22 +23,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  installPhase = ''
> -    runHook preInstall
> -    install -D earlyoom $out/bin/earlyoom
> -  '' + lib.optionalString withManpage ''
> -    installManPage earlyoom.1
> -  '' + ''
> -    runHook postInstall
> +  postInstall = lib.optional withManpage ''

> Why?

Why what?
- If you mean why `optional withManpage`, it's because the `$man` output only exists when `withManpage` is enabled.
- If you mean why this `postInstall` script, it's to move man page (installed to `$out` by default) to separated output.
- If you mean why not manually install everything like the previous `installPhase`, I answered it in the previous reply.
