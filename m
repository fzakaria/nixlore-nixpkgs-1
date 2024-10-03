From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:44:49 +0000
Message-ID: <346043.rc1786254526@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6986cab64be7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6986cab64be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786254526
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21925,6 +21925,13 @@ with pkgs;
> [...]
>      python = python3;
> +    stdenv =
> +      # libxml2 is a dependency of xcbuild. Avoid an infinite recursion by using a bootstrap stdenv
> +      # that does not propagate xcrun.
> +      if stdenv.hostPlatform.isDarwin then
> +        darwin.bootstrapStdenv
> +      else
> +        stdenv;

Same as previous question about `atf`.
