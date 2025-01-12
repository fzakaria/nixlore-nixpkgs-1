From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpack-mpi: workaround darwin link error / append '-mpi' to pname
Date: Sun, 12 Jan 2025 10:12:44 +0000
Message-ID: <371421.rc1912414882@nixpkgs.nixlore.dev>
In-Reply-To: <371421.rc1912412348@nixpkgs.nixlore.dev>
References: <371421@nixpkgs.nixlore.dev> <371421.rc1912412348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371421#discussion_r1912414882
X-GitHub-Login: GaetanLepage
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

Yes, I understand. And I won't be blocking this PR for this obviously.

Nevertheless, this is a bit more than a purely stylistic suggestion. Overriding the package with a custom `src` (local path or `fetchFromGitHub` with `rev instead of `tag`) can break the evaluation as `tag` would not exist anymore.
Using `version` is significantly more robust in this regard.
Again, no hard feeling and we can keep it this way if such is your preference.
