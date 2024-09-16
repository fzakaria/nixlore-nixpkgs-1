From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Mon, 16 Sep 2024 18:27:23 +0000
Message-ID: <341867.c2353615413@nixpkgs.nixlore.dev>
In-Reply-To: <341867@nixpkgs.nixlore.dev>
References: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2353615413
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh interesting! I'll try the same. I did attempt to look through that
selection code but got lost XD

On Mon, Sep 16, 2024, 11:22 jeff84 ***@***.***> wrote:

> I think it could be a problem with
> boot.kernelPackages =
> config.boot.zfs.package.latestCompatibleLinuxPackages;
> For me it seems like this option picks the pkgs.linuxPackages-libre
> kernel package.
>
> If I select
> boot.kernelPackages = pkgs.linuxPackages_6_10;
> it's working normally as expected.
>
> ~ % uname -a
> Linux zellat2nix 6.10.10 #1-NixOS SMP PREEMPT_DYNAMIC Thu Sep 12 09:13:13 UTC 2024 x86_64 GNU/Linux
> ~ % lsmod| grep iwlwifi
> iwlwifi               561152  1 iwlmvm
> cfg80211             1347584  3 iwlmvm,iwlwifi,mac80211
> firmware_class         57344  19 btrtl,snd_soc_avs,snd_hda_intel,intel_ipu6,xhci_pci_renesas,btmtk,snd_sof,drm_display_helper,intel_ipu6_isys,btintel,snd_soc_hdac_hda,btbcm,iwlwifi,btusb,mei_vsc_hw,xe,i915,cfg80211,intel_ishtp
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2353605065>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAIMDPCPSPOC5AWJP26I5DZW4OV3AVCNFSM6AAAAABOG6TT4OVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDGNJTGYYDKMBWGU>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
