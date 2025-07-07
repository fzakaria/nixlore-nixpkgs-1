From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.fwupd: Conflicting definition values for `services.fwupd.daemonSettings.EspLocation'
Date: Mon, 07 Jul 2025 14:24:42 +0000
Message-ID: <423212.c3045411743@nixpkgs.nixlore.dev>
In-Reply-To: <423212@nixpkgs.nixlore.dev>
References: <423212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423212#issuecomment-3045411743
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the bug I was hitting, the issue is actually that `config.boot.loader.efi.efiSysMountPoint` may contain a trailing slash, which breaks the current version of `fwupd`. I think I do need help writing this PR.
