From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 22:53:55 +0000
Message-ID: <336983.rc1744598052@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1744598052
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/dm-verity.nix b/nixos/modules/system/boot/systemd/dm-verity.nix
> @@ -0,0 +1,65 @@
> [...]
> +      # dm-verity needs additional udev rules from LVM to work.
> +      services.lvm.enable = true;
> +
> +      # The additional targets and store paths allow users to integrate verity-protected devices
> +      # through the systemd tooling.
> +      systemd = {
> +        additionalUpstreamUnits = [
> +          # https://github.com/systemd/systemd/blob/main/units/veritysetup-pre.target

These comments linking to docs add almost no relevant information, quite to the contrary they introduce noise that is distracting.
