From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sun, 22 Oct 2023 14:32:43 +0000
Message-ID: <262579.rc1367916163@nixpkgs.nixlore.dev>
In-Reply-To: <262579.rc1367859624@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev> <262579.rc1367859624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#discussion_r1367916163
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -243,10 +248,62 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # Normal qemu package does not have installcheck make target.
> +  # toolsOnly has custom check.
> +  doInstallCheck = toolsOnly;
> +
> +  installCheckPhase =
> +    if toolsOnly
> +    then ''

`null` avoided a rebuild of `qemu`, but I guess `optionalString` (`""`) is more idiomatic.
