From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: link included executables by their resolved paths
Date: Thu, 03 Apr 2025 09:56:43 +0000
Message-ID: <395705.rc2026634377@nixpkgs.nixlore.dev>
In-Reply-To: <395705.rc2026631089@nixpkgs.nixlore.dev>
References: <395705@nixpkgs.nixlore.dev> <395705.rc2026631089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395705#discussion_r2026634377
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -125,9 +125,18 @@ runCommand (lib.appendToName "with-packages" emacs).name
>              local origin_path=$2
>              local dest_path=$3
>  
> -            # Add the path to the search path list, but only if it exists
> +            # Add the path to the search path list, but only if it exists.
> +            # Executables in /bin are linked by their resolved paths in case they are
> +            # relative symlinks (which break when 'lndir'ed as is).

One more push with a link to the issue and i'm done :sweat_smile:
