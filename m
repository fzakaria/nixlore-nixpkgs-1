From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 16:43:26 +0000
Message-ID: <406740.rc2124407149@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124407149
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/schema-export.nix b/pkgs/development/cuda-modules/_cuda/db/schema-export.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  hasValue = name: value: !(value == null || value == { } || value == [ ]);
> +in
> +{
> +  options = {
> +    archive.sha256 = mkOption {
> +      # Skips empty `extraConstraints`
> +      apply = lib.filterAttrs hasValue;

Cool!
