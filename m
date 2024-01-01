From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initrd verify stage 2
Date: Mon, 01 Jan 2024 00:02:51 +0000
Message-ID: <273593.c1873060154@nixpkgs.nixlore.dev>
In-Reply-To: <273593@nixpkgs.nixlore.dev>
References: <273593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273593#issuecomment-1873060154
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbraud It would probably be best to share that here: https://discourse.nixos.org/t/boot-time-integrity-checks-for-the-nix-store/36793

But the short version of my findings is that you can't actually verify that files are in the right locations with fs-verity, so e.g. it doesn't protect against the `bash` and `systemd` binaries being swapped, causing PID 1 to be a shell.
