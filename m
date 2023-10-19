From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Thu, 19 Oct 2023 12:38:25 +0000
Message-ID: <261694.rc1365459712@nixpkgs.nixlore.dev>
In-Reply-To: <261694.patch.6c4c32cf9083@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.patch.6c4c32cf9083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1365459712
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/macos-host.nix b/nixos/lib/testing/macos-host.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +{
> +  config = lib.mkIf hostPkgs.stdenv.hostPlatform.isDarwin {
> +    defaults = {
> +      virtualisation.host.pkgs = hostPkgs;
> +
> +      # Mounting the whole nix store from the host is the default because
> +      # this makes rebuilds of the VMs much faster and the VMs smaller.

```suggestion
      # On non-darwin, mounting the whole nix store from the host is the default because
      # this generally makes rebuilds of the VMs faster and the VMs smaller, while reducing
      # disk I/O.
```

The differences aren't immense, so I've toned it down a bit. Definitely reduces I/O though.
