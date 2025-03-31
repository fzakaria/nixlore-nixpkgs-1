From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.6.1 -> 17.6.3, switch to requireFile
Date: Mon, 31 Mar 2025 20:19:19 +0000
Message-ID: <393795.rc2021711684@nixpkgs.nixlore.dev>
In-Reply-To: <393795.rc2021166947@nixpkgs.nixlore.dev>
References: <393795@nixpkgs.nixlore.dev> <393795.rc2021166947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393795#discussion_r2021711684
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
> @@ -99,11 +98,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  src = fetchzip {
> -    url = "${baseUrl}/core/VMware-Workstation-${version}-${build}.x86_64.bundle.tar";
> -    sha256 = "sha256-VzfiIawBDz0f1w3eynivW41Pn4SqvYf/8o9q14hln4s=";
> -    stripRoot = false;
> -  } + "/VMware-Workstation-${version}-${build}.x86_64.bundle";
> +  src = requireFile {
> +    name = "VMware-Workstation-Full-${version}-${build}.x86_64.bundle";

17.6.3 does indeed have Full in the name and is no longer shipped in a tarball
