From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Sun, 21 Jan 2024 19:34:53 +0000
Message-ID: <282401.rc1461076767@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.08702014a400@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.08702014a400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1461076767
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/macos-host.nix b/nixos/lib/testing/macos-host.nix
> @@ -0,0 +1,18 @@
> [...]
> +      # this generally makes rebuilds of the VMs faster and the VMs smaller, while reducing
> +      # disk I/O.
> +      # However, on macOS it currently leads to many crashing guest processes.
> +      virtualisation.useNixStoreImage = true;
> +
> +      # Without this, the store image uses "raw" instead of "qcow2" and
> +      # that throws some errors on macOS on startup of the VM
> +      # TODO: remove when `raw` errors are fixed.

Do we have an issue for this?
