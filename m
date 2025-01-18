From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: init at 0.21.0
Date: Sat, 18 Jan 2025 22:47:19 +0000
Message-ID: <374312.rc1921263317@nixpkgs.nixlore.dev>
In-Reply-To: <374312.rc1921210464@nixpkgs.nixlore.dev>
References: <374312@nixpkgs.nixlore.dev> <374312.rc1921210464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374312#discussion_r1921263317
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  writeShellScript,
> +  srcOnly,
> +  removeReferencesTo,
> +}:
> +let
> +  version = "0.21.0";
> +
> +  pnpm = callPackage ../../../development/tools/pnpm/generic.nix {

~~I've updated this to follow the patterns of other pnpm versions. The lockfile in this case requires a very specific pnpm version (pnpm_8 and pnpm_9 don't work), and the error when using these versions seem to indicate we *must* use 9.0.0-alpha.8~~ (https://github.com/NixOS/nixpkgs/commit/34b647452041c6df5b5cdbae574a1fffcc95fdbd)

I have another (possibly better) version of this that patches out the requirement for a specific pnpm version (224e386358a0a7b83f4c8092f76e5c63da1db805) -- after doing some testing I have updated the PR to this version.
