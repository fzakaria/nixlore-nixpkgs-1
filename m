From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:11:34 +0000
Message-ID: <346043.rc1786112806@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.639108ea70bc@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.639108ea70bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786112806
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libsbuf/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  outputs = [
> +    "out"
> +    "dev"
> +    "man"
> +  ];
> +
> +  srcs = [

Having to update four `fetchurl` hashes is a bit painful for upgrades. Is there a tarball we could fetch instead, or maybe we could even just clone the FreeBSD `src` repository with `fetchgit`? Sure, it’s big, but most users will just be getting the binaries instead. It would be great if this could be something that would work with `nix-update-script`.
