From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Wed, 18 Dec 2024 19:36:16 +0000
Message-ID: <365854.rc1890745102@nixpkgs.nixlore.dev>
In-Reply-To: <365854.rc1890708313@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.rc1890708313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1890745102
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -136,6 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    # Fix https://github.com/NixOS/nixpkgs/issues/365587
> +    mkdir -p $out/lib
> +    ln -s ${pam}/lib/libpam.so.0 $out/lib/libpam.so.0

Something like this : 
PS : That was have try first.

```
preFixup = ''
  patchelf --set-rpath "${pam}/lib:$out/lib:$(patchelf --print-rpath $out/bin/vmtoolsd)" $out/bin/vmtoolsd
'';
```
