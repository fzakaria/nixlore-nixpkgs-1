From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Mon, 01 Jul 2024 08:50:46 +0000
Message-ID: <323154.rc1660698787@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1659493832@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1659493832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1660698787
X-GitHub-Login: SomeoneSerge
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

Ok, there was already an alias in place, and in this PR it place two roles:

- Supporting darwin
- Working around the hash issue

For the former, I'd replace the logic with `if jaxlib.meta.unsupported then jaxlib-bin else jaxlib` to look at `platforms` instead of `broken`. For the latter, I hope we can work around the instability soon.

> And if the build version is broken, the packages should keep working.

Yes but whether shipping a substitute "product" counts as "it's still working" is a matter of setting expectations.

Anyway I see now that my comment was out of scope
