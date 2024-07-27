From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-tools: fix cross compilation
Date: Sat, 27 Jul 2024 20:29:44 +0000
Message-ID: <330495.rc1694014066@nixpkgs.nixlore.dev>
In-Reply-To: <330495.patch.67adae7a865a@nixpkgs.nixlore.dev>
References: <330495@nixpkgs.nixlore.dev> <330495.patch.67adae7a865a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330495#discussion_r1694014066
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cri-tools/default.nix b/pkgs/tools/virtualization/cri-tools/default.nix
> @@ -30,11 +31,12 @@ buildGoModule rec {
>    installPhase = ''
>      runHook preInstall
>      make install BINDIR=$out/bin
> -
> +  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

I'd replace:

>$out/bin/crictl completion $shell > crictl.$shell
>      installShellCompletion crictl.$shell

With:

> installShellCompletion --cmd crictl --$shell <($out/bin/crictl completion $shell)

(No writing to file is required.)
