From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Sat, 24 Feb 2024 08:23:45 +0000
Message-ID: <290662.c1962296612@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1962296612
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pcscd daemon is only triggered/launched after starting firefox-esr in the debian-latest podman container, never on the NixOS host. The  journalctl  |grep pcsc output above was only thanks to the testing in the debian-latest container. The Terminal output says nothing about the behavior on the host itself. On the host itself, there is no output at all, if I only test the eid card reader on NixOS itself.  After restarting the PC, inserting the eid card in the eid reader, connecting the reader to the PC and launching firefox-esr in NixOS, and running journalctl -u pcscd -e   , I get nothing in the Terminal output. So it is indeed tough to solve....

```
⋉ journalctl -u pcscd -b
-- No entries --

⋉ journalctl -u pcscd -e
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
-- No entries --

```
