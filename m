From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-drivers: 4.11.3 -> 4.12.1
Date: Mon, 03 Feb 2025 22:30:45 +0000
Message-ID: <378627.c2632314954@nixpkgs.nixlore.dev>
In-Reply-To: <378627@nixpkgs.nixlore.dev>
References: <378627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378627#issuecomment-2632314954
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uh, I didn't check if there were updates. I'll float the idea of adding a `passthru.updateScript = nix-update-script { };` line. See the [wiki article](https://wiki.nixos.org/wiki/Nixpkgs/Update_Scripts) on it, for example.

Sounds good, as the auto-update currently [fails](https://nixpkgs-update-logs.nix-community.org/linuxPackages.tuxedo-drivers/2025-01-12.log).
It seems like `linuxPackages` are special, as they have a different versioning scheme, but also not always (unsure why)? As for example this [auto-update](https://github.com/NixOS/nixpkgs/commit/255bcd6fea77f6b9c46e9413004189ffeb19da3f) worked out of the box, probably just because of the version missing the kernel version prefix.

So I guess a manual updater would need to be used here, but I also think this seems like a bigger issue and I don't know if it makes sense to fix it in this single instance. Sadly I couldn't find related issues yet (my biggest struggle with nix :D).
