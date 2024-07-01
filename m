From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Mon, 01 Jul 2024 08:15:14 +0000
Message-ID: <323154.rc1660652496@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1659493832@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1659493832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1660652496
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6114,13 +6114,13 @@ self: super: with self; {
>      IOKit = pkgs.darwin.apple_sdk_11_0.IOKit;
>    };
>  
> -  jaxlib = self.jaxlib-build;
> +  jaxlib = if self.jaxlib-build.meta.broken then self.jaxlib-bin else self.jaxlib-build;

Ok, let me expand on what I see. The decision is up to you.

Some observations:
1. The "if broken then jaxlib-bin else jaxlib-build" logic existed in the jax package.
2. Other packages are depending on `jaxlib`.
3. jaxlib-build is broken and supports the Linux platform only.
4. jaxlib-build is pretty complex and interweaves with upstream's build system.

Given (4), I believe it increases the chances of the package breaking on the next update. And given (3), it means that all the packages depending on `jaxlib` currently won't be able to support macOS.

That's what led me to move the exiting logic (1). That way, all the packages can get macOS support. And if the build version is broken, the packages should keep working.
