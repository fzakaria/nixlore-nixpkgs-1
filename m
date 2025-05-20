From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 17:02:58 +0000
Message-ID: <405607.rc2098471605@nixpkgs.nixlore.dev>
In-Reply-To: <405607.rc2098349451@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.rc2098349451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098471605
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -1,11 +1,13 @@
> [...]
> +  php83,
>    nixosTests,
>  }:
>  
> -php.buildComposerProject2 (finalAttrs: {
> +# NOTE: davis does not support php 8.4 yet
> +#       https://github.com/tchapi/davis/issues/195
> +php83.buildComposerProject2 (finalAttrs: {

> I'd add to all-packages.nix since it is overriding packages

This is what I've done! After reading the docs you linked again it very clearly says :

> Packages found in the name-based structure are automatically included, without needing to be added to all-packages.nix. However if the implicit attribute defaults need to be changed for a package, this must still be declared in all-packages.nix
