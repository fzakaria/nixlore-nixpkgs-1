From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Wed, 03 Jul 2024 11:22:54 +0000
Message-ID: <323154.rc1664031673@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1662888881@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1662888881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1664031673
X-GitHub-Login: zimbatm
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

Switched to this logic
