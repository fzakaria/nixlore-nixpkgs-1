From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: init at 0.21.0
Date: Thu, 10 Apr 2025 23:09:42 +0000
Message-ID: <374312.rc2038531060@nixpkgs.nixlore.dev>
In-Reply-To: <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
References: <374312@nixpkgs.nixlore.dev> <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374312#discussion_r2038531060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    # We need to pass the patched source code, so pnpm sees the patched version
> +    src = stdenv.mkDerivation {
> +      name = "${finalAttrs.pname}-patched-source";
> +      phases = [
> +        "unpackPhase"
> +        "patchPhase"
> +        "installPhase"
> +      ];

We never want to set phases in packages.
