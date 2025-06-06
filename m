From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: Remove!
Date: Fri, 06 Jun 2025 04:33:55 +0000
Message-ID: <414321.rc2131478315@nixpkgs.nixlore.dev>
In-Reply-To: <414321.rc2130325690@nixpkgs.nixlore.dev>
References: <414321@nixpkgs.nixlore.dev> <414321.rc2130325690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414321#discussion_r2131478315
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8168,96 +8180,85 @@ with pkgs;
> [...]
> -      null
> -    else
> -      libcCrossChooser stdenv.targetPlatform.libc;
> +      let
> +        inherit (stdenv.hostPlatform) libc;
> +        # libc is hackily often used from the previous stage. This `or`
> +        # hack fixes the hack, *sigh*.
> +      in

Eh you are free to introduce that, but for this PR I think it is premature, because I didn't need another one of these yet.
