From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.0.10 -> 4.2.0
Date: Fri, 17 Nov 2023 08:43:47 +0000
Message-ID: <267899.rc1396873932@nixpkgs.nixlore.dev>
In-Reply-To: <267899.rc1396336919@nixpkgs.nixlore.dev>
References: <267899@nixpkgs.nixlore.dev> <267899.rc1396336919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267899#discussion_r1396873932
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -160,10 +162,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    # to remove "cycle detected in the references"
> -    mkdir -p $dev/lib/wireshark
> -    mv $out/lib/wireshark/cmake $dev/lib/wireshark
> -  '' + (if stdenv.isDarwin && withQt then ''
> +    moveToOutput $out/lib/cmake $dev

It was because the `dev` output wasn't created, although it was stated in `outputs`. Also, no development files have been installed at all. Fixed by installing the `Development` component.
