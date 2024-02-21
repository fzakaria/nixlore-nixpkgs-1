From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Wed, 21 Feb 2024 23:50:05 +0000
Message-ID: <282401.rc1498449015@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.08702014a400@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.08702014a400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1498449015
X-GitHub-Login: Gabriella439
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

I actually cannot reproduce this problem on a small test VM, so I'm not sure if I should keep this option (which I cargo-culted from https://github.com/NixOS/nixpkgs/pull/261694)
