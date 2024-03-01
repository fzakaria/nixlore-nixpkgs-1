From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Fri, 01 Mar 2024 17:56:45 +0000
Message-ID: <290662.c1973637404@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1973637404
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing more digging today into this very persistent bug, I got the following Terminal output. It means that pcscd.service just self-terminates 1 minute after being started, even when I don't launch any web browser at all. I encounter this behavior on both my laptop and desktop. Both run NixOS 24.05 (unstable)

```
 ⋉ sudo systemctl start pcscd.service 
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ date
Fri Mar  1 06:44:51 PM CET 2024
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    active   running   PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   running   PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    inactive dead      PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   listening PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ systemctl list-units --all|grep pcsc
  pcscd.service                                                                          loaded    inactive dead      PC/SC Smart Card Daemon
  pcscd.socket                                                                           loaded    active   listening PC/SC Smart Card Daemon Activation Socket
ulysses-laptop ~ as 🧙 ⋉ date
Fri Mar  1 06:45:57 PM CET 2024
```
