From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bpool for grub files in zfsroot test
Date: Tue, 24 Oct 2023 11:33:44 +0000
Message-ID: <262982.rc1370014036@nixpkgs.nixlore.dev>
In-Reply-To: <262982.rc1370012618@nixpkgs.nixlore.dev>
References: <262982@nixpkgs.nixlore.dev> <262982.rc1370012618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262982#discussion_r1370014036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -682,20 +686,32 @@ in {
>      createPartitions = ''
>        machine.succeed(
>            "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
> -          + " mkpart primary linux-swap 1M 1024M"
> -          + " mkpart primary 1024M -1s",
> +          + " mkpart primary 1M 100MB"  # bpool

Ok. Just read the discussion above. I think we sort of agree, but let's just use your solution for now.
