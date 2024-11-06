From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: Apply scaling factor in Wayland
Date: Wed, 06 Nov 2024 00:19:06 +0000
Message-ID: <348427.rc1830238002@nixpkgs.nixlore.dev>
In-Reply-To: <348427.patch.59ed3fa2c48d@nixpkgs.nixlore.dev>
References: <348427@nixpkgs.nixlore.dev> <348427.patch.59ed3fa2c48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348427#discussion_r1830238002
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/scarab/default.nix b/pkgs/tools/games/scarab/default.nix
> @@ -1,13 +1,10 @@
>  {
>    lib,
> +  bc,
>    buildDotnetModule,
>    fetchFromGitHub,
> -  glibc,

Removing these is good if they aren't needed, but I think it should be a separate commit from the wrapper, in case we need to bisect/revert.
