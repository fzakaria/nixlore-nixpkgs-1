From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:22:59 +0000
Message-ID: <346043.rc1786056414@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786056414
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -20,6 +20,18 @@ let
> [...]
> +
> +  mkBootstrapStdenv =
> +    stdenv:
> +    stdenv.override (old: {
> +      extraBuildInputs = map (
> +        pkg:
> +        if lib.isDerivation pkg && lib.getName pkg == "apple-sdk" then
> +          pkg.override { enableBootstrap = true; }

Wasn’t this handled at one point by `apple-sdk` defaulting `enableBootstrap` to a conditional that could detect this state? I don’t feel fantastic about this name‐based special casing, but IIRC there were earlier versions I liked even less, so if this is required then I’m okay with it :)
