From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpack-mpi: workaround darwin link error / append '-mpi' to pname
Date: Sun, 12 Jan 2025 10:05:33 +0000
Message-ID: <371421.rc1912413347@nixpkgs.nixlore.dev>
In-Reply-To: <371421.rc1912412348@nixpkgs.nixlore.dev>
References: <371421@nixpkgs.nixlore.dev> <371421.rc1912412348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371421#discussion_r1912413347
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
> @@ -63,7 +71,7 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      homepage = "https://github.com/opencollab/arpack-ng";
> -    changelog = "https://github.com/opencollab/arpack-ng/blob/${src.rev}/CHANGES";
> +    changelog = "https://github.com/opencollab/arpack-ng/blob/${finalAttrs.src.tag}/CHANGES";

this is a pretty standard thing to do in nixpkgs and is part of the original file. I just updated it to use final attirib pattern due to needing to be able to toggle the check phase -- I don't want to update the whole file based on whatever way the wind is blowing in nixpkgs. the goal of this change is to fix the build. let's just focus on that.

thanks for looking at the change.
