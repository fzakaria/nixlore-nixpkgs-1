From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 23:44:36 +0000
Message-ID: <322388.rc1655643431@nixpkgs.nixlore.dev>
In-Reply-To: <322388.rc1654756229@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.rc1654756229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1655643431
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1362,7 +1434,14 @@ in
> [...]
> -        inherit (prevStage) binutils binutils-unwrapped;
> +        binutils-unwrapped = super.binutils-unwrapped.override {
> +          # GNU binutils tries to avoid causing a rebuild of LLVM by using its source from a previous stage,
> +          # which results in an evaluation error when binutils is disabled in the bootstrap.
> +          # Removing it from `__bootPackages` prevents an evaluation error.
> +          stdenv = self.stdenv // {
> +            __bootPackages = builtins.removeAttrs self.stdenv.__bootPackages [ "binutils-unwrapped" ];
> +          };

I ended up dropping this part because stage 4 doesn’t actually propagate binutils-unwrapped. The point of the throw early is to catch evaluation errors, but the final `allowedRequisites` should catch it if itslips into the stdenv.
