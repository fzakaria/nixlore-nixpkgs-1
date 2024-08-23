From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: revert commit breaking authentication when brcmfmac is used
Date: Fri, 23 Aug 2024 08:34:47 +0000
Message-ID: <333091.c2306586808@nixpkgs.nixlore.dev>
In-Reply-To: <333091@nixpkgs.nixlore.dev>
References: <333091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333091#issuecomment-2306586808
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was about `brcmfmac` which is the hardware I have and test on. Your issue is about the `broadcom-wl` driver.

Arch Linux (Debian too) appears to carry a patch for it, see https://gitlab.archlinux.org/archlinux/packaging/packages/wpa_supplicant/-/blob/main/0007-nl80211-add-extra-ies-only-if-allowed-by-driver.patch?ref_type=heads
There is a also a related kernel change: https://patchwork.kernel.org/project/linux-wireless/patch/20211212221310.5453-1-merlijn@wizzup.org/


Also, I'm guessing that if the issue is tied with some specific behavior of `wpa_supplicant`, you could try with `iwd`?
