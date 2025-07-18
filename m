From: "last-genius" <last-genius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/xen: declarative `libxenlight`, part I
Date: Fri, 18 Jul 2025 10:43:15 +0000
Message-ID: <363388.rc2215727657@nixpkgs.nixlore.dev>
In-Reply-To: <363388.patch.685d07918980@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev> <363388.patch.685d07918980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388#discussion_r2215727657
X-GitHub-Login: last-genius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen/oxenstored.nix b/nixos/modules/virtualisation/xen/oxenstored.nix
> @@ -0,0 +1,142 @@
> +# Xen Project Hypervisor OCaml-based Xen Store Daemon configuration.
> +# Used in dom0 by default, but can also be used in a stubdomain.

This comment slightly confused me.

Only C-xenstored can run as a stubdomain at the moment, hence this language in `sysconfig/xencommons`:
```
## Type: string
## Default: xenstored
#
# Select xenstore implementation, this can be either
# of these below.
# Only evaluated if XENSTORETYPE is "daemon". <------ (i.e. if "domain", then only cxenstored)
#
# This can be either of:
#  * /usr/sbin/oxenstored
#  * /usr/sbin/xenstored
```
I don't think the current config allows choosing XENSTORETYPE either, unless I'm missing something (I hope you'll excuse me, I'm coming at this from the xen side, and not terribly familiar with nix. This is a great and much appreciated effort, eventually being able to declaratively declare domains in nix would be great!)
