From: "JosefKatic" <JosefKatic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite fails to see device
Date: Sat, 30 Mar 2024 20:59:18 +0000
Message-ID: <281975.c2028467441@nixpkgs.nixlore.dev>
In-Reply-To: <281975@nixpkgs.nixlore.dev>
References: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975#issuecomment-2028467441
X-GitHub-Login: JosefKatic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got here since setting this package as broken caused me issues while updating flakes. I have tried to reproduce what you described with my config, since I never had any issue with `trezor-suite`. What I have found out is that just installing `trezor-udev-rules` is not enough. I use `services.trezord.enable = true;` After disabling this, I got into the same situation you described. Please make sure you have `services.trezord.enable` set to true (which also installs `trezor-udev-rules`). After enabling it back, everything started to work again.
