From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_24: 2.24.8 -> 2.24.9
Date: Sun, 13 Oct 2024 08:37:56 +0000
Message-ID: <348038.c2408885022@nixpkgs.nixlore.dev>
In-Reply-To: <348038@nixpkgs.nixlore.dev>
References: <348038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348038#issuecomment-2408885022
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM but the CI is failing to build...

I think the test failure is pre-existing. Not sure why hydra does not run it by default. `nix build --no-link github:NixOS/nixpkgs#nixVersions.nix_2_24.passthru.tests.upgrade` fails here as:

```
$ nix build --no-link github:NixOS/nixpkgs#nixVersions.nix_2_24.passthru.tests.upgrade -L
...
vm-test-run-nix-upgrade> machine # Failed to stop nix-store.mount
vm-test-run-nix-upgrade> machine # the following new units were started: run-credentials-systemd\x2dtmpfiles\x2dresetup.service.mount, sysinit-reactivation.target, systemd-tmpfiles-resetup.service
vm-test-run-nix-upgrade> machine # [   21.495105] nixos[1020]: switching to system configuration /nix/store/jvkq0w49jqy390i39g7lyzramsz1gnjg-nixos-system-nixos-24.11pre-git failed (status 4)
```

It looks like a race between running a test and shutting down a VM.
