From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: revert install script to fix regression for certain firmware
Date: Sun, 25 May 2025 10:35:21 +0000
Message-ID: <410687.c2907745791@nixpkgs.nixlore.dev>
In-Reply-To: <410687@nixpkgs.nixlore.dev>
References: <410687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410687#issuecomment-2907745791
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am honestly, failing to see the problem here. 

https://github.com/NixOS/nixpkgs/commit/de6905ee3749082bb256ddbc30010b79c489f5c6 - tidies up the boot menu, especially for specialisation setups

https://github.com/NixOS/nixpkgs/commit/95030d7eb31bcba8b01a0d05673e4a508bdc7017 - makes the install script preserve the previous boot order set it in your system. If Limine is the set as the default, it will remain default. If it is in the third place, it will remain in the third place. 

In which way either of these commits are breaking your setup? 

Is it related to systemd initrd and plymouth or not? If it still happens without them, they should not be mentioned at all. 

> script which deploys the boot loader isn't running

It is supposed to be run everytime someone does a nixos-rebuild boot or switch. That behaviour is unchanged. However, what changed between those mentioned commits is: if Limine was previously installed and in one of the boot entries, the position of Limine entry won't be changed.
