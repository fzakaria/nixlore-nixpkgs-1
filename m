From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.taskwarrior: fix bounds error
Date: Sat, 05 Apr 2025 11:40:37 +0000
Message-ID: <396136.rc2029848551@nixpkgs.nixlore.dev>
In-Reply-To: <396136.patch.c44749debf49@nixpkgs.nixlore.dev>
References: <396136@nixpkgs.nixlore.dev> <396136.patch.c44749debf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396136#discussion_r2029848551
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2675,6 +2675,14 @@ self: super: {
>      '';
>    }) super.feedback;
>  
> +  # https://github.com/maralorn/haskell-taskwarrior/pull/12
> +  taskwarrior = appendPatches [
> +    (fetchpatch {

`name` is always nice, but ok.
