From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildInLinuxVM: switch from 9p to virtiofs
Date: Thu, 12 Dec 2024 14:09:17 +0000
Message-ID: <362081.rc1882199112@nixpkgs.nixlore.dev>
In-Reply-To: <362081.rc1871552850@nixpkgs.nixlore.dev>
References: <362081@nixpkgs.nixlore.dev> <362081.rc1871552850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362081#discussion_r1882199112
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -339,7 +343,7 @@ rec {
>      args = ["-e" (vmRunCommand qemuCommandLinux)];
>      origArgs = args;
>      origBuilder = builder;
> -    QEMU_OPTS = "${QEMU_OPTS} -m ${toString memSize}";
> +    QEMU_OPTS = "${QEMU_OPTS} -m ${toString memSize} -object memory-backend-file,id=mem,size=${toString memSize}M,mem-path=/dev/shm,share=on -machine memory-backend=mem";

Probably the safer choice.
