From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Improve arm none eabi generated binary size
Date: Thu, 25 Jan 2024 00:00:30 +0000
Message-ID: <283629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283629
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

  Decrease the size of arm-none-eabi when using newlib-nano as libc.
    
  Newlib-nano is used to decrease the produced binary size as much as
  possible.
  
  As such, it is usually built with `-Os`
  along with `-fdata-sections` and `-ffunction-sections` flags to allow
  better discarding using `-Wl,--gc-sections`.
  
  `libstdc++` in this case should also be built with the same flags and with
  disabled exceptions in order to reduce its binary size considerably.
  
  The above match the behavior of the upstream GNU Arm Embedded toolchain.

## Testing done

Compiled a large firmware project for cortex-m4 and compared with upstream GNU Arm Embedded toolchain. Was getting ~350kb for nixpkgs toolchain vs ~266kb with upstream. After the changes I get ~266kb with nixpkgs toolchain.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283629
base-commit: dd66e39ec4c7252fab7e6f8fd57b5ab2a3c7d63c
