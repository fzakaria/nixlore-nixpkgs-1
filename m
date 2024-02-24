From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Sat, 24 Feb 2024 05:11:22 +0000
Message-ID: <290808.rc1501346218@nixpkgs.nixlore.dev>
In-Reply-To: <290808.patch.5cb48378d622@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev> <290808.patch.5cb48378d622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#discussion_r1501346218
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
> @@ -58,6 +58,8 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
>        # Corretto's actual built is triggered via `gradle`.
>        gradle --console=plain --no-daemon ${task}
>  
> +      set -xv

Is this needed to fix the Darwin build?
