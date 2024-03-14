From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Thu, 14 Mar 2024 09:55:18 +0000
Message-ID: <281710.c1997060492@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-1997060492
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nadir-ishiguro Glad you got it working! The `*-bin` variants of Firefox, whether from `nixpkgs` or from https://github.com/mozilla/nixpkgs-mozilla, are not patched to look in the `$out/lib/mozilla/native-messaging-hosts` folder, which is why neither the derivation override or NixOS options (which just apply the override for you, to the package at `programs.firefox.package`, default `pkgs.firefox`) will not work for those packages.

They do, however, check `~/.mozilla/native-messaging-hosts`. That Home Manager option (`programs.firefox.nativeMessagingHosts`) places them there, but it seems to have been [merged after the 23.11 release](https://github.com/nix-community/home-manager/pull/4952), and may not work for everyone, yet.
