From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Thu, 19 Oct 2023 12:39:38 +0000
Message-ID: <261694.rc1365461889@nixpkgs.nixlore.dev>
In-Reply-To: <261694.patch.6c4c32cf9083@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.patch.6c4c32cf9083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1365461889
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/macos-host.nix b/nixos/lib/testing/macos-host.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +      # Mounting the whole nix store from the host is the default because
> +      # this makes rebuilds of the VMs much faster and the VMs smaller.
> +      # However, on macOS it currently leads to many crashing guest processes.
> +      virtualisation.useNixStoreImage = true;
> +      # Without this, the store image uses "raw" instead of "qcow2" and
> +      # that throws some errors on macOS on startup of the VM
> +      virtualisation.writableStore = true;

```suggestion
      # TODO: remove when `raw` errors are fixed.
      virtualisation.writableStore = true;
```

To record the intent. Maybe also for the line above?
