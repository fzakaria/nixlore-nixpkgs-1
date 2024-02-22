From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Thu, 22 Feb 2024 01:43:36 +0000
Message-ID: <282401.rc1498513524@nixpkgs.nixlore.dev>
In-Reply-To: <282401.rc1498449015@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.rc1498449015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1498513524
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/macos-host.nix b/nixos/lib/testing/macos-host.nix
> @@ -0,0 +1,18 @@
> [...]
> +{
> +  config = lib.mkIf hostPkgs.stdenv.hostPlatform.isDarwin {
> +    defaults = {
> +      # On non-darwin, mounting the whole nix store from the host is the default because
> +      # this generally makes rebuilds of the VMs faster and the VMs smaller, while reducing
> +      # disk I/O.
> +      # However, on macOS it currently leads to many crashing guest processes.
> +      virtualisation.useNixStoreImage = true;

Had this on an intel mac. I can try it again on my new apple silicon.

In the mean time, please try again with a big VM. I observed so many random crashes.
