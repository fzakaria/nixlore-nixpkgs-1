From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 09 Feb 2024 09:13:47 +0000
Message-ID: <282022.c1935571917@nixpkgs.nixlore.dev>
In-Reply-To: <282022@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#issuecomment-1935571917
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing that gives me pause is the handling of `root=`, and how it relates to #285254. I think we might instead want something like
> 
> ```
> options.boot.initrd.rootFS = mkOption {
>   type = types.enum [ "fstab" "gpt-auto" ];
> };
> ```
> 
> so that it can be extended with the other options that systemd supports in the future, rather than having this `boot.initrd.gptAutoRoot.enable` option.

I agree here. There are various methods of how systemd can setup the mounts, and I think rather than having one or another (i.e. `fileSystems`, `systemd-veritysetup`, or `systemd-gpt-auto-root`), this might be a more future-proof solution.
