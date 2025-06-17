From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.testcontainers: 4.10.0 -> 4.11.0
Date: Tue, 17 Jun 2025 15:44:28 +0000
Message-ID: <417242.rc2152603748@nixpkgs.nixlore.dev>
In-Reply-To: <417242.patch.99cced3edae4@nixpkgs.nixlore.dev>
References: <417242@nixpkgs.nixlore.dev> <417242.patch.99cced3edae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417242#discussion_r2152603748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
> @@ -16,16 +17,27 @@
> [...]
>  
> +  patches = [
> +    # Bypass the socket address inference logic which fails in the nix sandbox:
> +    # docker.errors.DockerException: Error while fetching server API version: ('Connection aborted.', FileNotFoundError(2, 'No such file or directory'))
> +    # https://github.com/testcontainers/testcontainers-python/pull/832
> +    (fetchpatch {
> +      name = "fix-get-docker-socket";
> +      url = "https://github.com/testcontainers/testcontainers-python/pull/832/commits/a6bcc12153c17b2aa498148af8b9a8258d86476b.patch";

This URL returns 406 for me.
