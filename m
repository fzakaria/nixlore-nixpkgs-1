From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 08:17:36 +0000
Message-ID: <263203.rc1371341914@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.f827f7ad7b8b@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.f827f7ad7b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1371341914
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -275,33 +275,38 @@ in
> [...]
>            fi
> -        '';
> +          ln --symbolic --force --no-dereference "$wrapperDir" "${wrapperDir}-tmp"
> +          mv --no-target-directory "${wrapperDir}-tmp" "${wrapperDir}"
> +          rm --force --recursive "$old"
> +        else
> +          # For initial setup
> +          ln --symbolic "$wrapperDir" "${wrapperDir}"

I don't think this is robust. This line runs if `$wrapperDir` is not a symlink, but that doesn't necessarily mean that `$wrapperDir` does not exist. If it exists and is a regular file, this command will fail. If it exists and is a directory, the symlink will be created *inside* `$wrapperDir`. Should the condition be `-e` instead of `-L` on line 294?
