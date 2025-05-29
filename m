From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.vmware: fix build for 6.15
Date: Thu, 29 May 2025 22:01:36 +0000
Message-ID: <411885.rc2114815654@nixpkgs.nixlore.dev>
In-Reply-To: <411885.rc2113706688@nixpkgs.nixlore.dev>
References: <411885@nixpkgs.nixlore.dev> <411885.rc2113706688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411885#discussion_r2114815654
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -14,8 +15,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "philipl";
>      repo = "vmware-host-modules";
> -    tag = "w17.6.3";
> -    hash = "sha256-n9aLpHcO7m51eRtcWWBfTpze0JIWvne+UcYACoA5afc=";
> +    rev = "workstation-17.6.3";

Do you intend to keep your repo up indefinitely? Often, people delete repos once their PR is merged.

Of course, nothing on the internet is eternal[^1] but if the upstream died and a fork established itself as a new active upstream, the chance of it disappearing is lower than that of a transient fork.

[^1]: We have a [tarball mirror](https://github.com/NixOS/infra/blob/main/modules/tarball-mirror.nix) and tarballs are [uploaded to Software Heritage](https://www.tweag.io/blog/2020-06-18-software-heritage/) but currently, ~~they still will not be used if the URL breaks: https://github.com/NixOS/nixpkgs/issues/53653~~  **Edit:** `fetchurl` will [fall back to tarballs.nixos.org](https://github.com/NixOS/nixpkgs/blob/053a55708c5e67166464fe10c02590f17a0b58d8/pkgs/build-support/fetchurl/builder.sh#L167)
