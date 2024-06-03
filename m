From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release: disallow aliases
Date: Mon, 03 Jun 2024 15:17:16 +0000
Message-ID: <316680.rc1624638214@nixpkgs.nixlore.dev>
In-Reply-To: <316680.patch.1c87deda6286@nixpkgs.nixlore.dev>
References: <316680@nixpkgs.nixlore.dev> <316680.patch.1c87deda6286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316680#discussion_r1624638214
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
> @@ -17,7 +17,12 @@
>  , # Strip most of attributes when evaluating to spare memory usage
>    scrubJobs ? true
>  , # Attributes passed to nixpkgs. Don't build packages marked as unfree.
> -  nixpkgsArgs ? { config = { allowUnfree = false; inHydra = true; }; }
> +  nixpkgsArgs ? {
> +    config = {
> +      allowUnfree = false;

Is there any reason `allowAliases = false` wasn't added for this one?
