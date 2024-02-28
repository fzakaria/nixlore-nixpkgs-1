From: "LogicalOverflow" <LogicalOverflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: fix permissions of file copied from store
Date: Wed, 28 Feb 2024 15:54:31 +0000
Message-ID: <289575.rc1506190708@nixpkgs.nixlore.dev>
In-Reply-To: <289575.rc1501702074@nixpkgs.nixlore.dev>
References: <289575@nixpkgs.nixlore.dev> <289575.rc1501702074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289575#discussion_r1506190708
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -70,6 +70,8 @@ in stdenv.mkDerivation (finalAttrs: rec {
>          hash = "sha256-Tzxxs0gKw6vymbaXIzH8tK5VgUrpOIp9vcWQ/zxnRCc=";
>        };
>  
> +  patches = [ ./fix-copied-permissions.patch ];

Thanks for the pointer, I added a comment explaining the patch and linked the relevant nixpkgs issue.

I don't think the patch makes sense to include upstream, as this feels very much like a nix-specific issue. (Copying files from a template including file permissions feels like a sane approach in general, and it's only an issue because nix makes the template read-only.)
