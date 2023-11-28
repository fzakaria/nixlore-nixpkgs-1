From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Tue, 28 Nov 2023 21:42:16 +0000
Message-ID: <269551.rc1408453215@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1407565442@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1407565442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1408453215
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -89,6 +89,10 @@ rec {
>          # is why we use the more obscure "bfd" and not "binutils" for this
>          # choice.
>          else                                     "bfd";
> +      # The standard lib directory name on *other* implementations of this system, not nixpkgs'
> +      libDir = if final.isLinux && (final.isx86_64 || final.isMips64 || final.isPower64)
> +               then "lib64"
> +               else "lib";

Yeah no objections. We briefly discussed this in todays Nixpkgs Architecture Team meeting, @roberth opened this issue to consider splitting `lib` further: https://github.com/NixOS/nixpkgs/issues/270666

But that's not blocking in any way for this PR
