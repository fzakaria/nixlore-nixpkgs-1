From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Wed, 01 May 2024 18:51:17 +0000
Message-ID: <306791.rc1586648261@nixpkgs.nixlore.dev>
In-Reply-To: <306791.patch.1e443beb3058@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev> <306791.patch.1e443beb3058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#discussion_r1586648261
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -23,12 +23,14 @@
>  , libvdpau
>  , llvmPackages
>  , lm_sensors
> +, mesa

> It's not bootstrapped, I'm using a native (for the build machine) build of Mesa to provide the intel-clc tool that is needed for cross builds.

How about adding the executable path into [`disallowedReferences`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-disallowedRequisites) to make sure that the `outPath`s are free from such references?

To avoid explicitly using the `.__spliced` attribute for such purpose, consider using `mesaNative` instead of `mesa` as a `<pkg>.override` argument, and specify `{ mesaNative = buildPackages.mesa; }` inside `all-packages.nix`.
```suggestion
, mesaNative
```
