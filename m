From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.0.10 -> 4.2.0
Date: Thu, 16 Nov 2023 21:07:24 +0000
Message-ID: <267899.rc1396336919@nixpkgs.nixlore.dev>
In-Reply-To: <267899.patch.9479c06213ab@nixpkgs.nixlore.dev>
References: <267899@nixpkgs.nixlore.dev> <267899.patch.9479c06213ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267899#discussion_r1396336919
X-GitHub-Login: Tungsten842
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

I'm not sure if this is the cause but I am getting this while building:
```
checking for references to /build/ in /nix/store/656h1583nni7wslmznp3c77nx7sxcqk7-wireshark-qt-4.2.0...
gzipping man pages under /nix/store/656h1583nni7wslmznp3c77nx7sxcqk7-wireshark-qt-4.2.0/share/man/
patching script interpreter paths in /nix/store/656h1583nni7wslmznp3c77nx7sxcqk7-wireshark-qt-4.2.0
stripping (with command strip and flags -S -p) in  /nix/store/656h1583nni7wslmznp3c77nx7sxcqk7-wireshark-qt-4.2.0/lib /nix/store/656h1583nni7wslmznp3c77nx7sxcqk7-wireshark-qt-4.2.0/bin
find: '/nix/store/xhpmr4c6ha4h5kkfiagv2snpryw53hqc-wireshark-qt-4.2.0-dev': No such file or directory
postPatchMkspecs
```
