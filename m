From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addOpenGLRunpath: deprecate
Date: Mon, 25 Dec 2023 11:00:59 +0000
Message-ID: <275241.rc1436059673@nixpkgs.nixlore.dev>
In-Reply-To: <275241.rc1436054977@nixpkgs.nixlore.dev>
References: <275241@nixpkgs.nixlore.dev> <275241.rc1436054977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275241#discussion_r1436059673
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -81,6 +83,8 @@ mapAliases ({
>    atom-beta = throw "'atom-beta' has been removed because discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
>    atomEnv = throw "'atomEnv' has been removed because 'atom' is discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
>    atomPackages = throw "'atomPackages' has been removed because 'atom' is discontinued and deprecated. Consider using 'pulsar', a maintained fork"; # Added 2023-10-01
> +  # Post 24.11 branch-off, this should throw an error in aliases.nix.
> +  autoAddOpenGLRunpathHook = lib.warn "autoAddOpenGLRunpathHook has been deprecated in favor of autoAddDriverRunpathHook" autoAddDriverRunpathHook;

I think displaying warnings suggesting the new alternatives is not a bad thing. At least so long as they don't create much noise, and as long as the CI (Ofborg, Hydra) is happy.

Both are satisfied (I think) in the case of `addOpenGLRunpath`
