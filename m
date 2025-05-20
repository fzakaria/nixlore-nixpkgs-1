From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: remove deprecated SYSFS udev rule
Date: Tue, 20 May 2025 22:14:07 +0000
Message-ID: <332311.rc2098956146@nixpkgs.nixlore.dev>
In-Reply-To: <332311.patch.ff62fe413603@nixpkgs.nixlore.dev>
References: <332311@nixpkgs.nixlore.dev> <332311.patch.ff62fe413603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332311#discussion_r2098956146
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/brscan5.nix b/nixos/tests/brscan5.nix
> @@ -48,6 +48,10 @@ import ./make-test-python.nix (
>        print(scanimage)
>        assert """device `brother5:net1;dev0' is a Brother b ADS-1200""" in scanimage
>        assert """device `brother5:net1;dev1' is a Brother a ADS-1200""" in scanimage
> +
> +      # Confirm systemd-udevd no longer logs errors about SYSFS
> +      logs = machine.succeed('journalctl --unit systemd-udevd')
> +      assert "Invalid key 'SYSFS'" not in logs

This can now be replaced by adding the new udev setup hook to the derivation's native build inputs.
See #407629
