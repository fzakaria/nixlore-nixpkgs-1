From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.1.8 -> 2.2.1
Date: Fri, 15 Mar 2024 02:43:08 +0000
Message-ID: <291484.rc1525692891@nixpkgs.nixlore.dev>
In-Reply-To: <291484.patch.c9e25644450b@nixpkgs.nixlore.dev>
References: <291484@nixpkgs.nixlore.dev> <291484.patch.c9e25644450b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291484#discussion_r1525692891
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -55,10 +55,6 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> -  cargoPatches = lib.optionals stdenv.isDarwin [

Is this the reason that the build fails on darwin? I noticed that this was only originally tested on x86_64-linux, but this is a darwin patch, so this should have been built or tested on darwin without this before commiting. Could someone test if re-adding this fixes the darwin build? I do not have a darwin machine myself so I cannot test this.
