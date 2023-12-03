From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle firmware glob patterns
Date: Sun, 03 Dec 2023 19:51:09 +0000
Message-ID: <264052.rc1413195726@nixpkgs.nixlore.dev>
In-Reply-To: <264052.rc1413182523@nixpkgs.nixlore.dev>
References: <264052@nixpkgs.nixlore.dev> <264052.rc1413182523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264052#discussion_r1413195726
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -66,8 +66,8 @@ for module in $rootModules; do
>      fi
>  done
>  
> -mkdir -p $out/lib/firmware

Yes, it is either that or change the initrd to use:
```
"/lib".source = "${modulesClosure}/lib"; 
```
That would make it more like what you did for the regular initrd, but I don't if it would break anything:
https://github.com/NixOS/nixpkgs/blob/a0ba4615da4053ce59c6367a3aa276c1a8d24d9e/nixos/modules/system/boot/stage-1.nix#L352-L354
