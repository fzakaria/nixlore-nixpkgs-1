From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hardened module breaks boot.
Date: Sat, 21 Sep 2024 15:06:37 +0000
Message-ID: <343516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343516
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blame/e88358265511d3a73b30dc6e4c15579844b35280/nixos/modules/profiles/hardened.nix#L46

Turning off this above parameter allows me to boot again. I could not exactly identify what exact pieces of my configuration need this to be disabled, but here is my best description of what is happening.

1. HP 845 G10 starts
2. systemd-boot installed by lanzaboote allows me to choose a generation.
3. I start the generation in question.
4. Secureboot verifies the EFI stub successfully
5. Computer reboots immediately

Notice that it does not even enter systemd stage 1.

I can only suspect that maybe lanzaboote is doing some unexpected access to freed memory, but I couldn't test yet if it's actually lanzaboote fault. That is because it is really annoying on my laptop to disable secure boot and re-enable it later. So maybe someone can help me verify here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343516
