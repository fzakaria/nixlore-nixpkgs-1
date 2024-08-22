From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Thu, 22 Aug 2024 14:10:35 +0000
Message-ID: <328873.rc1727138425@nixpkgs.nixlore.dev>
In-Reply-To: <328873.rc1727091103@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev> <328873.rc1727091103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#discussion_r1727138425
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    ++ (lib.lists.optional xenSupport xen-slim)
> +    ++ (lib.lists.optional (!legacyKVM) libkvmi)
> +    ++ (lib.lists.optional withVMIFS fuse);
> +
> +  configureFlags =
> +    lib.lists.optional (!xenSupport) "--disable-xen"
> +    ++ (lib.lists.optional legacyKVM "--enable-kvm-legacy")
> +    ++ (lib.lists.optional withVMIFS "--enable-vmifs");

The parenthesis removal is fine, but are you sure about removing `lists`? Declaring the library explicitly seems more reasonable to me, instead of using the generic alias. Pretty much all other PRs I've written use the explicit `lib.{lists,strings,attrsets,modules,options}.*` declaration. It may be shorter to remove it, but it's a helpful indicator to what type of data the library is handling here.
