From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu_full: remove unavailable buildInputs
Date: Thu, 15 Aug 2024 02:25:00 +0000
Message-ID: <334749.rc1717797006@nixpkgs.nixlore.dev>
In-Reply-To: <334749.patch.9dbe8e16c96c@nixpkgs.nixlore.dev>
References: <334749@nixpkgs.nixlore.dev> <334749.patch.9dbe8e16c96c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334749#discussion_r1717797006
X-GitHub-Login: AndersonTorres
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

I would recommend something like `lib.meta.availableOn stdenv.hostPlatform ceph`.
