From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup + FIDO2 + `--fido2-with-client-pin=false`: fails to prompt for unlock at boot
Date: Sun, 12 Nov 2023 04:47:38 +0000
Message-ID: <265367.c1807001964@nixpkgs.nixlore.dev>
In-Reply-To: <265367@nixpkgs.nixlore.dev>
References: <265367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265367#issuecomment-1807001964
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It definitely sounds like a race; like the device isn't appearing before the `systemd-cryptsetup@` service needs it too *some of the time*. For things like key files, systemd creates unit dependencies on the appropriate devices/mounts, but I don't see how it could do that for `fido2-device=auto`.
