From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pprof: 0-unstable-2024-09-25 -> 0-unstable-2025-03-02
Date: Fri, 07 Mar 2025 21:25:03 +0000
Message-ID: <387655.rc1985732162@nixpkgs.nixlore.dev>
In-Reply-To: <387655.rc1983808377@nixpkgs.nixlore.dev>
References: <387655@nixpkgs.nixlore.dev> <387655.rc1983808377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387655#discussion_r1985732162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pp/pprof/package.nix b/pkgs/by-name/pp/pprof/package.nix
> @@ -2,19 +2,26 @@
> [...]
> +    hash = "sha256-pvjKxBHIL1wq24Hsq3UOtYh+MEH4G1dOSz4lEyiTPRc=";
>    };
>  
> +  buildInputs = [
> +    libllvm
> +  ];
> +
> +  nativeCheckInputs = buildInputs;

llvm-symbolizer is a binary that is being executed, so it needs to be definitely in native*Inputs.

> I also feel like it is off, as I would've expected that to be implicitly the case, but apparently not.

Why? we are using gcc.

> It is a go project, maybe the buildGoModule needs that ?

I wouldn't know how. It doesn't. The tests call it.
