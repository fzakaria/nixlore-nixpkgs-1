From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:41:22 +0000
Message-ID: <346043.rc1786248721@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6986cab64be7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6986cab64be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786248721
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23887,6 +23887,17 @@ with pkgs;
> [...]
> +
> +  atf = callPackage ../by-name/at/atf/package.nix {
> +    stdenv =
> +      # atf is a dependency of libiconv. Avoid an infinite recursion with `pkgsStatic` by using a bootstrap stdenv.
> +      if stdenv.hostPlatform.isDarwin then
> +        darwin.bootstrapStdenv
> +      else
> +        stdenv;

Any disadvantage to using this bootstrap `stdenv` unconditionally here? Might we want `atf` to have a bootstrap version instead?
