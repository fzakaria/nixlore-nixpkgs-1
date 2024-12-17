From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-vm-tools: Fix PAM
Date: Tue, 17 Dec 2024 16:51:06 +0000
Message-ID: <365854.rc1888877241@nixpkgs.nixlore.dev>
In-Reply-To: <365854.rc1888869964@nixpkgs.nixlore.dev>
References: <365854@nixpkgs.nixlore.dev> <365854.rc1888869964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365854#discussion_r1888877241
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -136,6 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    # Create symlink for libpam.so.0

Hi, 

You have read the issue ?
This Fix that : 

`openat(AT_FDCWD, "/nix/store/j8dclhkzygnwd0rsfh038jadza57x1rs-open-vm-tools-12.5.0/lib/libpam.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)`

Best Regards
