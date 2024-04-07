From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: reference 32-bit binaries only if multiArch
Date: Sun, 07 Apr 2024 10:54:36 +0000
Message-ID: <302172.rc1554942217@nixpkgs.nixlore.dev>
In-Reply-To: <302172.patch.9bcd91ba09db@nixpkgs.nixlore.dev>
References: <302172@nixpkgs.nixlore.dev> <302172.patch.9bcd91ba09db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302172#discussion_r1554942217
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -18,6 +18,7 @@
>  , passthru ? {}
>  , extraPreBwrapCmds ? ""
>  , extraBwrapArgs ? []
> +, multiArch ? false # Whether to include 32bit packages

If we're lifting this up to the wrapper, could you remove the default from the builder? That way it's clear where it's declared.
