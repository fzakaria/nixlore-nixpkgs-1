From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Mon, 09 Dec 2024 12:37:35 +0000
Message-ID: <337345.c2527813220@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2527813220
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently upgraded to 24.11 and followed the instructions to add to actkbd what `sound.mediaKeys` did. However, that doesn't seem to work: `amixer` says `Mixer attach default error: Host is down`.

Also playing sound via ALSA doesn't work as root at all (tried with `speaker-test`, fails with the same error).

I guess this is because actkbd runs as root and PipeWire runs as a user service, which makes sense.

But it also means that we have no way to play sound as root or use system-wide volume hotkeys at all unless there's a workaround I'm not aware of.

Therefore I'd like to see the module come back with this PR, as it fixes both problems if I understand correctly.
