From: "nitinkmr333" <nitinkmr333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis does not decrypt non-root partitions using TPM2 at boot
Date: Sun, 19 Jan 2025 12:17:26 +0000
Message-ID: <357755.c2600835321@nixpkgs.nixlore.dev>
In-Reply-To: <357755@nixpkgs.nixlore.dev>
References: <357755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357755#issuecomment-2600835321
X-GitHub-Login: nitinkmr333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco Thank you, `neededForBoot = true` indeed works (as the drive is now unlocked in stage 1), but only if I do not use `/run` folder.
If I use some folder like `/mnt` then filesystem is unlocked and mounted correctly.
If I use `/run/media/nitin/...`, then lsblk shows that filesystem is mounted, but the folder is empty (I guess `/run/..` gets superseded by another mount).
Correct way is to not use `/run/...` folder and require `neededForBoot = true` for clevis.
