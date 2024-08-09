From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Fri, 09 Aug 2024 08:47:11 +0000
Message-ID: <333236.rc1711070910@nixpkgs.nixlore.dev>
In-Reply-To: <333236.patch.18dd486bb9b5@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev> <333236.patch.18dd486bb9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#discussion_r1711070910
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -87,6 +101,31 @@
> [...]
>      in checked;
>  
> +  # See https://nixos.org/manual/nixpkgs/unstable/#tester-runCommand
> +  runCommand = testers.invalidateFetcherByDrvHash (
> +    {
> +      hash ? pkgs.emptyFile.outputHash,
> +      name,
> +      script,

Should this be called `buildCommand` for consistency with `mkDerivation` ?
It's a bit of a mouthful though  :(
