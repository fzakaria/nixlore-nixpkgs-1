From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.vmware: fix build for 6.15
Date: Thu, 29 May 2025 11:31:15 +0000
Message-ID: <411885.rc2113762117@nixpkgs.nixlore.dev>
In-Reply-To: <411885.rc2113706688@nixpkgs.nixlore.dev>
References: <411885@nixpkgs.nixlore.dev> <411885.rc2113706688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411885#discussion_r2113762117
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

That would likely break when you delete your repo. We still want old versions of Nixpkgs to build.

If you do not want to wait for the PR to be merged, you can use commit hash from the upstream repo in `rev`, and include the patch as a file in Nixpkgs.
