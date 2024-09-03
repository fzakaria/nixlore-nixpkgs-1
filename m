From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 15:58:57 +0000
Message-ID: <336983.rc1742316540@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742316540
X-GitHub-Login: philiptaron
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

I couldn't find a PR _or_ an issue for this. Sort of shocking!
