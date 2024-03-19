From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Tue, 19 Mar 2024 17:39:13 +0000
Message-ID: <297224.rc1530821301@nixpkgs.nixlore.dev>
In-Reply-To: <297224.patch.d9264d056893@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev> <297224.patch.d9264d056893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#discussion_r1530821301
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
> @@ -211,6 +211,15 @@ in
>        '';
>      };
>  
> +    finalPartitions = lib.mkOption {

What's the benefit of making this an option over exposing it via `passthru`?
