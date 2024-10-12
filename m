From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Sat, 12 Oct 2024 09:59:26 +0000
Message-ID: <345980.rc1797673409@nixpkgs.nixlore.dev>
In-Reply-To: <345980.rc1794316829@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev> <345980.rc1794316829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#discussion_r1797673409
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -108,6 +108,7 @@ let
>  
>    commonStructuredConfig = import ./common-config.nix {
>      inherit lib stdenv version;
> +    rustAvailable = lib.meta.availableOn stdenv.hostPlatform rustc;

We shouldn't — I was doing it to 64-bit MIPS recently…
