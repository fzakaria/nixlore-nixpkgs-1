From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite fails to see device
Date: Sun, 31 Mar 2024 22:03:21 +0000
Message-ID: <281975.c2028921140@nixpkgs.nixlore.dev>
In-Reply-To: <281975@nixpkgs.nixlore.dev>
References: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975#issuecomment-2028921140
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can confirm that `trezor-suite` now works as expected as of `2726f127c15a4cc9810843b96cad73c7eb39e443` (the revision of `nixpkgs` used in my system flake), with `services.trezord.enable = true;`. i had tested this prior to opening this issue, and it did not work (at that point in time, with the revision i was using in the test environment).

> It would certainly be nice for trezor-suite to warn the user if the appropriate udev rules or trezord are not found.

the `trezor-suite` package [actually installs `trezord`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/blockchains/trezor-suite/default.nix#L51), but i'm not sure how the appimage utilizes it, if at all. given that it doesn't work without enabling the service on the host  machine, i think it's safe to say that if the appimage _does_ utilize the system `trezord` that it installs, it is  doing so incorrectly.

i definitely think it would benefit end users if, at minimum, the `trezor-suite` package noted the requirement to set `services.trezord.enable = true`.
