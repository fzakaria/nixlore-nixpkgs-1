From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nickel: 1.9.1 -> 1.10.0
Date: Thu, 20 Feb 2025 16:36:20 +0000
Message-ID: <382096.rc1963956127@nixpkgs.nixlore.dev>
In-Reply-To: <382096.patch.b016a90a5d52@nixpkgs.nixlore.dev>
References: <382096@nixpkgs.nixlore.dev> <382096.patch.b016a90a5d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382096#discussion_r1963956127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
> @@ -51,6 +51,12 @@ rustPlatform.buildRustPackage rec {
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  checkFlags = [
> +    # https://github.com/tweag/nickel/blob/1.10.0/git/tests/main.rs#L60
> +    # `cmd.current_dir(repo.path()).output()` errors with `NotFound`

I think that fails because we have no repo, right?
