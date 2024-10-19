From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Sat, 19 Oct 2024 08:19:27 +0000
Message-ID: <346443.c2423684677@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2423684677
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that the Bluetooth device discovery (and consequently, a Bluetooth mouse I own) stopped working after updating from https://github.com/paveloom/nixpkgs/commits/2809d61 to https://github.com/paveloom/nixpkgs/commits/3222e4f7.

Here's the log of the changes to `bluez` that happened in the meantime:

```console
$ git log --oneline --grep bluez 2809d61..3222e4f
3052d8e23003 bluez: add patch for musl 1.2.5
ae51a98646ce bluez: 5.76 -> 5.78 (#341994)
c4ba2c64b4d8 bluez: 5.76 -> 5.78
478bc3b40ccd bluez: python3.pkgs -> python3Packages
eeb076b7eda8 bluez: substitute --replace with --replace-fail (#337280)
b232187bd351 bluez: substitute --replace with --replace-fail
```

So, could the update to the new version have caused this? I tried reverting the commits, but that's too much to recompile.
