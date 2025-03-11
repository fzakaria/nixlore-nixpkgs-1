From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gcc-14 for cross due to broken symlink
Date: Tue, 11 Mar 2025 22:39:13 +0000
Message-ID: <383914.c2715859493@nixpkgs.nixlore.dev>
In-Reply-To: <383914@nixpkgs.nixlore.dev>
References: <383914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383914#issuecomment-2715859493
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR has landed on master and I tried to update my flake, but I get a different error now:

```
[ ... long build process ... ]
       > Removing compatibility symlink: /nix/store/nxwlwfyayaabinaxgf4p3mz4ffbaahk1-x86_64-unknown-linux-gnu-nolibc-gcc-14-20241116/lib32
       > Removing compatibility symlink: /nix/store/d5pmiwjrdgc9ln15g4x7xdrbbqgpcas2-x86_64-unknown-linux-gnu-nolibc-gcc-14-20241116-lib/lib32
       > Removing compatibility symlink: /nix/store/nxwlwfyayaabinaxgf4p3mz4ffbaahk1-x86_64-unknown-linux-gnu-nolibc-gcc-14-20241116/lib64
       > Removing compatibility symlink: /nix/store/d5pmiwjrdgc9ln15g4x7xdrbbqgpcas2-x86_64-unknown-linux-gnu-nolibc-gcc-14-20241116-lib/lib64
       > /nix/store/md93ycspqdq3arrv9ms0m4c33jssizgg-stdenv-linux/setup: line 315: type: install_name_tool: not found
       > Running phase: preFixupLibGccPhase
       > mv: cannot stat '/nix/store/d5pmiwjrdgc9ln15g4x7xdrbbqgpcas2-x86_64-unknown-linux-gnu-nolibc-gcc-14-20241116-lib/x86_64-unknown-linux-gnu/lib/libgcc_s.so': No such file or directory
```

Should be visible soon at https://github.com/SFrijters/nix-qemu-esp32c3-rust-example/actions/runs/13799449474/job/38599160336
or `$ nix build github:SFrijters/nix-qemu-esp32c3-rust-example/14e14f9184a8e86fc04c5964130060e79fb1c21c#elf-binary -L`.

@K900 Any idea for gcc: Tokyo Drift?
