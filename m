From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmInstallHook: extract nodejsInstall{Manuals,Executables}
Date: Sat, 24 Aug 2024 18:27:41 +0000
Message-ID: <336644.rc1730075546@nixpkgs.nixlore.dev>
In-Reply-To: <336644.patch.80a2825733fc@nixpkgs.nixlore.dev>
References: <336644@nixpkgs.nixlore.dev> <336644.patch.80a2825733fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336644#discussion_r1730075546
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
> @@ -9,7 +9,7 @@
>  , installShellFiles
>  }:
>  
> -{
> +rec {

It'd be nice to avoid this... In general I feel the need to put all of these hooks straight in top-level, and not inside the `npmHooks` attribute set.
