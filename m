From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cross-seed: create outputDir on start and re-enable test
Date: Sun, 23 Feb 2025 17:54:14 +0000
Message-ID: <384570.rc1966845233@nixpkgs.nixlore.dev>
In-Reply-To: <384570.patch.500a8bb9d58d@nixpkgs.nixlore.dev>
References: <384570@nixpkgs.nixlore.dev> <384570.patch.500a8bb9d58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384570#discussion_r1966845233
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cross-seed.nix b/nixos/tests/cross-seed.nix
> @@ -0,0 +1,44 @@
> [...]
> +        inherit (cfg) user group;
> +        mode = "700";
> +      };
> +
> +      services.cross-seed = {
> +        enable = true;
> +        settings = {
> +          outputDir = "/var/lib/cross-seed/output";

This is the default right? Maybe we should not set it to emphasize that we are testing with only the minimal set of required options?
