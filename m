From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Tue, 02 Jul 2024 17:07:39 +0000
Message-ID: <323154.rc1662888881@nixpkgs.nixlore.dev>
In-Reply-To: <323154.patch.62e36ed8169b@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.patch.62e36ed8169b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1662888881
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6114,13 +6114,14 @@ self: super: with self; {
>      IOKit = pkgs.darwin.apple_sdk_11_0.IOKit;
>    };
>  
> -  jaxlib = self.jaxlib-build;
> +  # Using the -bin version since the -source one is currently broken (see #323154)
> +  jaxlib = self.jaxlib-bin;

Personally, I've no preference as to whether this is implemented in `jax/default.nix` or in `python-packages.nix`. Let's keep this as a source build on `linux-*`. Let's keep it at `-bin` for `darwin-*` but use `meta.unsupported` instead of `broken`. With a comment that this is a macos exception
