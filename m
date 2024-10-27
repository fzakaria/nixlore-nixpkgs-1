From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnlfmt: use included `Makefile` for build
Date: Sun, 27 Oct 2024 18:17:57 +0000
Message-ID: <351547.rc1818154385@nixpkgs.nixlore.dev>
In-Reply-To: <351547.patch.b67280dd6fb1@nixpkgs.nixlore.dev>
References: <351547@nixpkgs.nixlore.dev> <351547.patch.b67280dd6fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351547#discussion_r1818154385
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fnlfmt/default.nix b/pkgs/development/tools/fnlfmt/default.nix
> @@ -11,30 +17,24 @@ stdenv.mkDerivation rec {
> [...]
> -
> -  installPhase = ''
> -    runHook preInstall
> -    install -D ./fnlfmt $out/bin/fnlfmt
> -    runHook postInstall
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/fnlfmt --help > /dev/null

runHooks are missing
