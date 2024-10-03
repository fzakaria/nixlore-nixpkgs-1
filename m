From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:45:03 +0000
Message-ID: <346043.rc1786946696@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.8e7056cc0762@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.8e7056cc0762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786946696
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/package.nix
> @@ -1,16 +1,26 @@
> [...]
> +mkAppleDerivation (finalAttrs: {
> +  releaseName = "AvailabilityVersions";
> +
> +  patches = [
> +    # Add support for setting an upper bound, which is needed by the `gen-headers` script.
> +    # It avoids having pre-process the DSL to remove unwanted versions.
> +    ./patches/0001-Support-setting-an-upper-bound-on-versions.patch
> +  ];

We don’t actually use it anymore, but I left dropping it out of this PR.
