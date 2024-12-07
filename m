From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: patch to fix openssl error
Date: Sat, 07 Dec 2024 17:34:51 +0000
Message-ID: <362601.rc1874537906@nixpkgs.nixlore.dev>
In-Reply-To: <362601.rc1874240831@nixpkgs.nixlore.dev>
References: <362601@nixpkgs.nixlore.dev> <362601.rc1874240831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362601#discussion_r1874537906
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedrive/package.nix b/pkgs/by-name/on/onedrive/package.nix
> @@ -17,7 +18,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "onedrive";
> -  version = "2.5.3";
> +  version = "2.5.3-1";

> Does the version not need to be incremented somehow to ensure that people who already have 2.5.3 installed receive the patch?

I think it would be worse in the end.

Patches and other source modifications are treated as phases, they are part of the build script.
Mangling the "downstream patch count" (DPC) into `version` string would not be useful for us, since we use `version` mainly to parameterize the pristine `src`.

On the other hand we could treat this DPC as an extra attribute.
However, the same file can be modified multiple times by different people (merge conflicts and deadlocks, anyone?).

The best I can think on this ground is a global counter, extracted from Git metadata.
But this becomes redundant - to update this global counter, we should  update the Git repo itself.

> Or does nixpkgs handle that itself?

Yes: when the user updates the channels and run the `nixos-rebuild` commands, they will grab the updated channels.
