From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 07:41:21 +0000
Message-ID: <336983.rc1743230957@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1742316540@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1742316540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1743230957
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +
> +        systemd = {
> +          enable = true;
> +          dmVerity.enable = true;
> +          root = "custom"; # systemd-veritysetup-generator takes care of mounting /
> +
> +          # We manually supply the config for systemd-tmpfiles, as the NixOS module doesn't
> +          # support tmpfiles config in the initrd, but the service is running anyways.

Actually, it's already merged: https://github.com/NixOS/nixpkgs/pull/307528

I'll need to adapt to using that, I guess.
