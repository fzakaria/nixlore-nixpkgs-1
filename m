From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disko: 1.11.0 -> 1.12.0
Date: Sat, 10 May 2025 12:09:03 +0000
Message-ID: <405812.r2830762281@nixpkgs.nixlore.dev>
In-Reply-To: <405812@nixpkgs.nixlore.dev>
References: <405812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405812#pullrequestreview-2830762281
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and runs fine. Seems to output a shell script that's at least syntactically correct. However (may be a known problem but still) some variables aren't used:

ShellCheck on disko's output
```ShellSession
$ shellcheck $(./results/disko-x86_64-linux/bin/disko --dry-run -m disko --flake github:dtomvan/puntbestanden#boomer)


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 219:
      format=vfat
      ^----^ SC2034 (warning): format appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 221:
      mountpoint=/boot
      ^--------^ SC2034 (warning): mountpoint appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 241:
  imageName=main
  ^-------^ SC2034 (warning): imageName appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 242:
  imageSize=2G
  ^-------^ SC2034 (warning): imageSize appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 243:
  name=main
  ^--^ SC2034 (warning): name appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 248:
    efiGptPartitionFirst=1
    ^------------------^ SC2034 (warning): efiGptPartitionFirst appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 252:
      device=/dev/nvme0n1p2
      ^----^ SC2034 (warning): device appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 253:
      discardPolicy=both
      ^-----------^ SC2034 (warning): discardPolicy appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 254:
      declare -a extraArgs=()
                 ^-------^ SC2034 (warning): extraArgs appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 255:
      declare -a mountOptions=(defaults)
                 ^----------^ SC2034 (warning): mountOptions appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 256:
      priority=''
      ^------^ SC2034 (warning): priority appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 257:
      randomEncryption=''
      ^--------------^ SC2034 (warning): randomEncryption appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 258:
      resumeDevice=1
      ^----------^ SC2034 (warning): resumeDevice appears unused. Verify use (or export if used externally).


In /nix/store/pqdskqapfppg864gzaz2ln1j767rw0zf-disko line 259:
      type=swap
      ^--^ SC2034 (warning): type appears unused. Verify use (or export if used externally).
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405812`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- disko
