From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Tue, 19 Nov 2024 04:28:03 +0000
Message-ID: <355111.rc1847623099@nixpkgs.nixlore.dev>
In-Reply-To: <355111.rc1837045051@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.rc1837045051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1847623099
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amazon-ec2-net-utils.nix b/nixos/modules/services/networking/amazon-ec2-net-utils.nix
> @@ -0,0 +1,80 @@
> [...]
> +          };
> +
> +          "policy-routes@" = {
> +            description = "Set up policy routes for %I";
> +            startLimitIntervalSec = 10;
> +            startLimitBurst = 5;
> +            wants = [ "refresh-policy-routes@%i.timer" ];
> +            # TODO: Need [Install] for Also = "refresh-policy-routes@%i.timer". systemd.services.<name> has no installConfig attribute.

Even the `[Install]` sections of units from `systemd.packages` are ignored in NixOS. But, AFAICT, the `[Install]` sections of those upstream units are doing absolutely nothing anyway. The only thing that `[Install]` does is create `Wants=` dependencies and its friends by creating `/etc/systemd/system/*.wants/*` symlinks when `systemctl enable` is run. e.g. Having `WantedBy=foo.service` in the `[Install]` section of `bar.service` means that running `systemctl enable bar.service` will create `/etc/systemd/system/foo.service.wants/bar.service -> ../bar.service`.

Of course this isn't a thing on NixOS; we create those statically during system build via the `systemd.$unittype.$name.wantedBy` options and its friends. The `Also=` directive just means that when you run `systemctl enable bar.service`, it also does the `enable` operation for anything in `Also=`. Given that *none* of the units in the upstream `amazon-ec2-net-utils` source tree do anything like `WantedBy=` in their `[Install]` sections, that means it all does effectively nothing.

Now, I've just realized that what that udev rule does is *marvelously stupid*. It runs `systemctl enable/disable --now` on those units. This is really poorly done. First of all, as I've just discussed, the `enable` operation will have no effect for these units normally. But if it did, it wouldn't work on NixOS thanks to the immutable store and `/etc/systemd/system/`. But the `--now` flag causes the units to be started/stopped too. So *really* that udev rule should be using `start` and `stop`, not `enable` and `disable`.

Wow. Really badly done by the amazon folks. `enable`/`disable` is supposed to be an administrator's decision, not the vendor's.

You'll want to fix the rule to not be stupid, and then merely adding the upstream units to `systemd.packages` (with patched paths) will work.
