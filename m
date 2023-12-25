From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] addOpenGLRunpath: deprecate
Date: Mon, 25 Dec 2023 10:46:48 +0000
Message-ID: <275241.rc1436056436@nixpkgs.nixlore.dev>
In-Reply-To: <275241.rc1436054977@nixpkgs.nixlore.dev>
References: <275241@nixpkgs.nixlore.dev> <275241.rc1436054977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275241#discussion_r1436056436
X-GitHub-Login: Scrumplex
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

Perhaps I should just remove the warnings in general? IIRC stuff usually gets added to `aliases.nix` and after some time they just throw an error.
