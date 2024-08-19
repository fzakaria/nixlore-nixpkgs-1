From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: apply patches for CVE-2022-48174, CVE-2023-42366, CVE-2023-42363, CVE-2023-42364 and CVE-2023-42365
Date: Mon, 19 Aug 2024 07:59:39 +0000
Message-ID: <334899.c2295912602@nixpkgs.nixlore.dev>
In-Reply-To: <334899@nixpkgs.nixlore.dev>
References: <334899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334899#issuecomment-2295912602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid that this makes a test hang on x86_64-linux and consequently is blocking the `nixos-unstable` channel.  (I retried multiple times.)

You can run it e.g. by
```bash
nix build -f. nixosTests.networking.scripted.dhcpSimple
```
Log: https://hydra.nixos.org/build/269972172/nixlog/3/tail

Curiously, it [succeeded on aarch64-linux](https://hydra.nixos.org/build/269984582) on Hydra.
