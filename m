From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixosTests.{lomiri-*,teleports}: Fix OCR
Date: Tue, 13 May 2025 17:56:41 +0000
Message-ID: <406759.c2877475373@nixpkgs.nixlore.dev>
In-Reply-To: <406759@nixpkgs.nixlore.dev>
References: <406759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406759#issuecomment-2877475373
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
puna@Carlos:~/.cache/nixpkgs-review/pr-406759
↪ nix-build --option allow-import-from-derivation false --no-out-link ./nixpkgs -A nixosTests.lomiri-calendar-app -A nixosTests.lomiri-camera-app -A nixosTests.lomiri-clock-app -A nixosTests.lomiri-docviewer-app -A nixosTests.lomiri-gallery-app -A nixosTests.lomiri-mediaplayer-app -A nixosTests.lomiri-music-app -A nixosTests.lomiri-system-settings -A nixosTests.teleports
/nix/store/wfhd1y1blvx6qr5yzdsvi13qrc328jbh-vm-test-run-lomiri-calendar-app-standalone
/nix/store/phwyqjq480llnccskjr1ra1qxk6x4101-vm-test-run-lomiri-camera-app-standalone
/nix/store/hc79h4m9dlacss1q35y70r7hjw5qlqzq-vm-test-run-lomiri-clock-app-standalone
/nix/store/3ggg3cxwrbg68byjw13qfabrmxrssjs6-vm-test-run-lomiri-docviewer-app-standalone
/nix/store/jvdjjb0970snk2vr24a0cjsv8xc23gim-vm-test-run-lomiri-gallery-app-standalone
/nix/store/vf3nbg0x4xx310amsakdg57w0sma2a47-vm-test-run-lomiri-mediaplayer-app-standalone
/nix/store/d1zxnaiwsrcmc2a900bli349d8xc67pr-vm-test-run-lomiri-music-app-standalone
/nix/store/x9blw2iwq2ry49j3yp3qspi0nq27g5hi-vm-test-run-lomiri-system-settings-standalone
/nix/store/c2z3sr0zdg5apac8kbxzjgdhyc9d6hza-vm-test-run-teleports-standalone
```

Changes should work fine.

(I expect aarch64-linux OfBorg to fail somewhere along the way, known issue…)

Edit: Failed as expected. Unsurprising during VM startup, because the hardware is just not fast enough at processing all of those VM tests in parallel. *sigh*…

```
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
timeout reached; test terminating...
```
