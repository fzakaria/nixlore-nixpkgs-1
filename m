From: "urob" <urob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu_full: remove unavailable buildInputs
Date: Thu, 15 Aug 2024 02:44:13 +0000
Message-ID: <334749.rc1717811577@nixpkgs.nixlore.dev>
In-Reply-To: <334749.rc1717797006@nixpkgs.nixlore.dev>
References: <334749@nixpkgs.nixlore.dev> <334749.rc1717797006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334749#discussion_r1717811577
X-GitHub-Login: urob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27112,7 +27112,7 @@ with pkgs;
>    prototool = callPackage ../development/tools/prototool { };
>  
>    qemu_kvm = lowPrio (qemu.override { hostCpuOnly = true; });
> -  qemu_full = lowPrio (qemu.override { smbdSupport = true; cephSupport = true; glusterfsSupport = true; });
> +  qemu_full = lowPrio (qemu.override { smbdSupport = true; cephSupport = stdenv.isLinux; glusterfsSupport = stdenv.isLinux; });

done
