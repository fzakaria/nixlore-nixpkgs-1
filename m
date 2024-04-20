From: "bam80" <bam80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: it's not possible to add ssh keys to x86_64 installation media (which is .ISO only)
Date: Sat, 20 Apr 2024 21:00:16 +0000
Message-ID: <305626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305626
X-GitHub-Login: bam80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SD images are currently built for aarch64 only:
https://hydra.nixos.org/search?query=sd_image

It makes it impossible to add  ssh keys to the x86_64 installation image (which is .ISO only), as it depends specifically on installation image with RW filesystem (for USB and SD cards) to add the keys:
https://github.com/NixOS/nixpkgs/pull/96991
> It makes it easy to add ssh keys to the
installation image (usb stick, sd-card on arm boards) by simply mounting
it and adding a keys to /root/.ssh/authorized_keys.

The feature is also officially documented:
https://nixos.org/manual/nixos/stable/#sec-installation-manual-networking
> If you would like to continue the installation from a different machine you can use activated SSH daemon. You need to copy your ssh key to either /home/nixos/.ssh/authorized_keys or /root/.ssh/authorized_keys (Tip: For installers with a modifiable filesystem such as the sd-card installer image a key can be manually placed by mounting the image on a different machine). Alternatively you must set a password for either root or nixos with passwd to be able to login.

As a result, the only way to do it is to generate custom .ISO, which diminishes all the idea of the adding ssh keys feature.

### Expected behavior
SD images should be built for all the platforms

@Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305626
