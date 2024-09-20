From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: remove `stubdomains` #TODO note
Date: Fri, 20 Sep 2024 13:15:07 +0000
Message-ID: <343111.rc1768598448@nixpkgs.nixlore.dev>
In-Reply-To: <343111.rc1768572061@nixpkgs.nixlore.dev>
References: <343111@nixpkgs.nixlore.dev> <343111.rc1768572061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343111#discussion_r1768598448
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -220,6 +235,56 @@ let
> [...]
> +    {
> +      gmp = extFile "gmp" ".tar.bz2";
> +      lwip = extFile "lwip" ".tar.gz";
> +      newlib = extFile "newlib" ".tar.gz";
> +      pciutils = extFile "pciutils" ".tar.bz2";
> +      polarssl = extFile "polarssl" "-gpl.tgz";
> +      tpm_emulator = extFile "tpm_emulator" ".tar.gz";
> +      zlib = extFile "zlib" ".tar.gz";

> Do these absolutely need to be vendored?

They do, unfortunately. MiniOS stubdomains require ancient versions of all of these libraries, and Xen patches them up as needed during the build process. I tried using nixpkgs' `.src`s[^1], but the build naturally failed as the patches Xen applies did not match the new versions' indexes.

> I guess we’re invoking their own Buildroot type thing to build their own Linux tree here?

More accurately, we're sneaking a whole new (non-Linux) kernel build in here.

> Happy to hear an explanation of what’s going on here and why this is a dumb request though

One of Xen's exclusive features is the stubdomain system. They're tiny, lightweight VMs that take away some of dom0's privilege over the system's hardware. You could have a stubdomain that runs the QEMU device model (`xen.qemu-system-i386`), removing the need for running it in dom0, thus improving the system's security by isolating this attack vector from the host.
MiniOS is one of the operating system/microkernel that runs inside a stubdomain, and is what Xen builds by default. One could also use a Linux-based or [MirageOS-based](https://github.com/NixOS/nixpkgs/pull/23955) stubdomain.

I'll try asking on XenDevel if building MiniOS with ancient dependencies is still relevant, and see what they answer.

[^1]: I tried doing this by adding a hacky function that takes the `${source}.src`, calls `tar` to package them using the correct file extensions, and copy them to the right places in the build's working directory.
